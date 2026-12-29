extends Control
class_name ui_character_menu

@export var char_grid:GridContainer
@onready var charsheet_loc=load("res://main/game/ui/character_display.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Autoload.character_menu=self
	refresh_classes()
	#add_new_character()
	hide()
	pass # Replace with function body.

var classes=[]#\

func refresh_classes():
	classes=[
"res://main/resources/classes/warrior.tres",
"res://main/resources/classes/ranger.tres",
"res://main/resources/classes/priest.tres",
"res://main/resources/classes/Rogue.tres",
"res://main/resources/classes/monk.tres",
"res://main/resources/classes/barbarian.tres",
"res://main/resources/classes/wizard.tres",
"res://main/resources/classes/druid.tres",
"res://main/resources/classes/paladin.tres",
"res://main/resources/classes/warlock.tres"

]
var names:Array[String]=["Pete","Joe","Karn","Fred"]

func create_party(amount=5):
	refresh_classes()
	for i in amount:
		add_new_character()
	Autoload.save_party()

func clean():
	for char in char_grid.get_children():
		char.queue_free()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inventory") and Autoload.current_map!=null:
		visible=!visible
		#show()

#func present_ability_options(char:res_entity):
	#var abilities=[]
	#var abpool=char.cclass.ability_pool.duplicate()
	#for i in 3:
		#var ab = abpool.pick_random()
		#abpool.erase(ab)
		#abilities.append(ab)
	#var selected_ability=abilities.pick_random()
	#char.cclass.ability_pool.erase(selected_ability)
	#char.abilities.append(selected_ability)
	pass

func get_random_race():
	return [
		load("res://main/resources/units/races/human.tres"),
		load("res://main/resources/units/races/darkelf.tres"),
		load("res://main/resources/units/races/elf.tres"),
		load("res://main/resources/units/races/dwarf.tres")
	].pick_random()

func add_new_character():
	if len(Autoload.warband.units)>=5:
		return
	var new_char:base_character=load("res://main/game/units/heroes/human.tscn").instantiate()
	var new_char_sheet:=res_entity.new()
	new_char_sheet.name=names.pick_random()
	new_char_sheet.race=get_random_race()
	new_char_sheet.body=new_char_sheet.race.body #"res://main/game/units/heroes/human.tscn"
	new_char_sheet.texture=new_char_sheet.race.textures.pick_random()
	var rand_class=classes.pick_random()
	classes.erase(rand_class)
	new_char_sheet.cclass= load(rand_class)#.duplicate(true)
	new_char_sheet.resource_type=new_char_sheet.cclass.resource_type
	#new_char_sheet.atribute_point=5
	#new_char_sheet.skill_point=1
	#new_char_sheet.passive_point=1
	#for i in 2:
		#var given_ability=new_char_sheet.cclass.ability_pool.pick_random()
		#new_char_sheet.cclass.ability_pool.erase(given_ability)
		#new_char_sheet.abilities.append(given_ability)
	new_char_sheet.items=new_char_sheet.cclass.starting_equipment
	#new_char_sheet.texture=new_char_sheet.cclass.class_textures.pick_random()
	var stats=Autoload.stats.keys()
	for res in Autoload.damage_types.values():
		new_char_sheet.resistances[res]+=new_char_sheet.race.resistances[res]
		pass
	for stat in stats:
		new_char_sheet[stat]+=new_char_sheet.race[stat]
	for i in 3:
		new_char_sheet[stats.pick_random()]+=1
	for i in len(new_char_sheet.cclass.primary_stats):
		var stat=new_char_sheet.cclass.primary_stats[i]
		new_char_sheet[stats[stat]]+=int(3/(i+1))
	#print(new_char_sheet.strength)
	var chardisplay:ui_character_sheet=charsheet_loc.instantiate()
	chardisplay.display_character(new_char_sheet)
	char_grid.add_child(chardisplay)
	Autoload.warband.add_unit_to_wb(new_char_sheet)
	
	pass

func display_warband():
	#clean()
	for warb in Autoload.warband.units:
		var chardisplay:ui_character_sheet=charsheet_loc.instantiate()
		chardisplay.display_character(warb)
		char_grid.add_child(chardisplay)

func _on_button_pressed() -> void:
	var dung =load("res://main/resources/dungeons/goblin_cave.tres").duplicate()
	Autoload.root_scene.start_dungeon(dung)
	hide()
	pass # Replace with function body.


func _on_cnchar_pressed() -> void:
	add_new_character()
	pass # Replace with function body.


func _on_visibility_changed() -> void:
	Autoload.save_party()
	if visible:
		clean()
		if Autoload.warband!=null:
			display_warband()
	else:
		clean()
		pass
	pass # Replace with function body.
