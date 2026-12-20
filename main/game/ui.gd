extends Control
class_name base_ui_handler

@export var buttoncontainer:GridContainer
@export var datacontainer:GridContainer
@export var action_tab:PanelContainer
var current_char:base_character=null
var current_playing:int=0
var won=false
@onready var ability_button:=preload("res://main/game/ui/abilty_button.tscn")
#@export var
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Autoload.ui_handler=self
	action_tab.hide()
	#player_turn()
	pass # Replace with function body.


func purge_abilities():
	for child in datacontainer.get_children():
		child.queue_free()
	for child in buttoncontainer.get_children():
		child.queue_free()


func win():
	await Util.wait_until(1)
	if won:
		return
	won=true
	print("game won")
	Autoload.save_party()
	Autoload.warband.gain_items(Autoload.current_dungeon.current_room.get_reward_loot())
	Autoload.warband.distribute_xp(Autoload.current_dungeon.current_room.get_reward_xp())
	await Util.wait_until(1)
	Autoload.root_scene.go_next_room()
	won=false
	#Autoload.current_map.room_enemies+=Autoload.current_map.room_enemies
	#Autoload.current_map.spawn_enemies()
	pass

func lose():
	if Autoload.warband.defeat():
		Autoload.root_scene.reload_room()
		Autoload.save_party()
		return
	#await Util.wait_until(1)
	#Autoload.current_adventure.placing-=1
	Autoload.current_adventure=null
	Autoload.current_dungeon=null
	Autoload.current_map.queue_free()
	Autoload.current_map=null
	Autoload.save_party()
	#Autoload.root_scene.start_dungeon(load("res://main/resources/dungeons/goblin_cave.tres"))
	Autoload.menu.show()
	#Autoload.current_map.queue_redraw()
	print("game lost")
	
func player_turn():
	if Autoload.current_map==null:
		return
	if Autoload.current_map.check_for_clear_room():
		win()
		return
	if Autoload.current_map.check_for_player_lost():
		lose()
		return
	if !Autoload.current_map.check_for_available_friends() and !Autoload.current_map.check_for_available_fiends():
		round_end()
		return
	if !Autoload.current_map.check_for_available_friends():
		monster_turn()
		return
	if len(Autoload.current_map.get_allies())==0:
		lose()
		return
	current_playing=1
	Autoload.current_map.player_turn()
	#Autoload.current_map.turn()
	pass

func check_end_counditions():
	if Autoload.current_map.check_for_clear_room():
		win()
		return true
	if Autoload.current_map.check_for_player_lost():
		lose()
		return true
	return false

func monster_turn():
	if Autoload.current_map==null:
		return
	if Autoload.current_map.check_for_clear_room():
		win()
		return
	current_playing=2
	await Autoload.current_map.enemy_turn()
	if Autoload.current_map.check_for_player_lost():
		lose()
		return
	player_turn()
	pass
	
func round_end():
	await Autoload.current_map.round_ends()
	if check_end_counditions():
		return
	#player_turn()
	start_new_round()
	pass
	
func start_new_round():
	#monster_turn()
	player_turn()
	
func wpath():
	if current_char==null or current_playing==2:
		print("happened the movement issue")
		return
	Autoload.current_map.clear_markers()
	await Autoload.current_map.walk_path()
	Autoload.current_map.movement_line.clear_points()
	Autoload.current_map.current_path.clear()
	select_target(current_char,true)

func _input(event: InputEvent) -> void:
	if Autoload.current_map!=null and !Autoload.current_map.check_for_available_friends() and current_playing==1:
		monster_turn()
		return

func add_movement_button(trg:base_character):
	var mbutton= Button.new()
	mbutton.text="move "+str(trg.movement)
	var st:Shortcut=Shortcut.new()
	var eact := InputEventAction.new()
	eact.action="walk"
	st.events.append(eact)
	mbutton.shortcut=st
	#mbutton.pressed.connect(Autoload.current_map.walk_path)
	mbutton.pressed.connect(wpath)
	#mbutton.pressed.connect(purge_abilities)
	return mbutton

var current_ability:res_ability=null
func mark_targets(ta:res_ability):
	Autoload.current_map.clear_markers()
	if current_char==null:
		return
	if !ta.keywords.has(Autoload.keywords.quick) and current_char.action_used or current_char.resource<ta.resource_cost:
		return
	if ta.keywords.has(Autoload.keywords.quick) and current_char.quick_action_used:
		if current_char.action_used:
			return
	var target_team=2
	if !ta.keywords.has(Autoload.keywords.attack):
		target_team=1
	var targets = Autoload.current_map.get_target_in_range(current_char.global_position,ta.range,target_team)
	if len(targets)>0:
		current_ability=ta
	for tt:base_character in targets:
		if ta.keywords.has(Autoload.keywords.attack):
			tt.marking()
		else:
			tt.mark_for_heal()
		#tt.marked=true
		#tt.modulate.r=10
		#print("marked")

func set_up_ability(button:ui_ability_button, ta:res_ability):
	button.button.pressed.connect(mark_targets.bind(ta))
	pass


func get_all_abilites(trg:base_character)->Array[res_ability]:
	var abis:Array[res_ability]=[] #trg.character_sheet.abilities.duplicate()
	for item in trg.character_sheet.items:
		if item.ability!=null:
			abis.append(item.ability)
	abis +=trg.character_sheet.abilities.duplicate()
	return abis

func select_target(trg:base_character,force=false):
	if trg==null:
		return
	if trg.marked and current_ability!=null and current_char!=null:
		if current_char.action_used and !current_ability.keywords.has(Autoload.keywords.quick):
			return
		if current_ability.keywords.has(Autoload.keywords.quick) and current_char.quick_action_used:
			if current_char.action_used:
				return
		if current_ability.keywords.has(Autoload.keywords.attack) or true:
			await current_char.attack(trg,current_ability)
			spawn_data(current_char)
			#select_target(current_char,true)
			if current_ability!=null and  ((current_char.action_used and current_char.quick_action_used)):
				_on_button_pressed()
			Autoload.current_map.clear_markers()
			if Autoload.current_map.check_for_clear_room():
				win()
			return
	if trg.team==1 and trg.is_available() and (current_char==null or current_char.is_available() )or force:
		action_tab.show()
		current_char=trg
		Autoload.current_map.movement_calc_start()
		purge_abilities()
		#buttoncontainer.add_child(add_movement_button(trg))
		for ability in get_all_abilites(trg):
			var button:ui_ability_button = ability_button.duplicate().instantiate() # #:= Button.new()
			#button.text=ability.name
			button.set_up(ability,trg)
			buttoncontainer.add_child(button)
			set_up_ability(button,ability)
			spawn_data(trg)
		await trg.stats_changed
		print("works")
		update_stats(trg)
		#if current_char==trg:
		#select_target(trg,true)
	pass

func update_stats(trg=base_character):
	return
	#if trg==current_char:
		#purge_abilities()
		#buttoncontainer.add_child(add_movement_button(trg))
		#for ability in get_all_abilites(trg):
			#var button := Button.new()
			##button.get_tooltip()
			##button
			#button.tooltip_text=str(ability.dices)+"d"+str(ability.sides)+"+"+str(ability.hit_bonus)
			#button.text=ability.name
			#buttoncontainer.add_child(button)
			#set_up_ability(button,ability)
			#spawn_data(trg)
		#await trg.stats_changed
		#update_stats(trg)

func get_res_name(res:Autoload.resource_types)->String:
	var tname =Autoload.resource_types.keys()[res]
	return str(tname)

func spawn_data(trg:base_character):
	for child in datacontainer.get_children():
		child.queue_free()
	datacontainer.add_child(add_movement_button(trg))
	var data=Label.new()
	data.text="health: "+str(trg.health)+"/"+str(trg.max_health)+" "
	data.text+=get_res_name(trg.character_sheet.resource_type)+": "+str(trg.resource)+"/"+str(trg.max_resource)
	datacontainer.add_child(data)
	pass

func _on_button_pressed() -> void:
	if current_char==null:
		return
	await current_char.activation_ends()
	current_char=null
	#current_char.exhaust()
	Autoload.current_map.activation_ended()
	purge_abilities()
	action_tab.hide()
	if current_playing==1:
		monster_turn()
	pass # Replace with function body.
