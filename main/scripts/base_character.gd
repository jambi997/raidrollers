extends CharacterBody2D
class_name base_character

@export var character_sheet: res_entity=null
@export var team=0
@export var col_shape:CollisionShape2D
@export var clicksense:Control
@export var sprite:Sprite2D
@export var max_exhaust_count=1
@onready var exhaust_count=max_exhaust_count
@export var canvas_group:CanvasGroup
var max_health:int=0
var health:int=0
var armor:Dictionary[Autoload.damage_types,int]={
	0:0,
	1:0,
	2:0,
	3:0,
	4:0,
	5:0,
	6:0,
	7:0
}
var alive=true
var evasion:int=0
var max_movement=4
var movement=max_movement
var action_used=false
var quick_action_used=false
#var ac=0
var resource=0
var max_resource=0
var hit_bonus_dice=0
var damage_bonus_dice=0
var hovered=false
signal attacked(target:base_character)
signal attack_missed(target:base_character)
signal enemy_hitted(target:base_character)
signal critikal_attacked(target:base_character)
signal healed(amount:int)
signal rage_gained
signal resource_gained
signal critical_healed
signal buffed
signal debuffed
signal got_hit(attacker:base_character)
signal got_hit_melee(attacker:base_character)
signal dot_received
signal damage_taken(amount:int)
signal stats_changed
signal movement_gained(amount:int)
signal dies
signal over_healed
signal evaded(attacker:base_character)
#signal blocked
signal turn_ended
signal receive_extra_attack_dice
var moving=false
var marked=false
@export var wmarkers: Array[Marker2D]
@export var helmet_marker:Marker2D
@export var armor_marker:Marker2D
@export var dual_wielder=false
@export var passives:Node2D
var dots:Node2D
#var extra_dices:Area2D[D]=[]

func get_enemy_team():
	if team==1:
		return 2
	if team==2:
		return 1

func call_stats_changed(damage:int):
	stats_changed.emit()

func set_up_healthbars():
	var healthbar:base_data_display=load("res://main/game/ui/character_state_data.tscn").instantiate()
	healthbar.set_up(self)
	add_child(healthbar)

func _ready() -> void:
	if canvas_group==null:
		Autoload.save_party()
		printerr("no cg ",name,character_sheet.name,Autoload.current_dungeon.name)
	canvas_group.material=load("res://main/game/ui/joinedoutline.tres").duplicate() as ShaderMaterial
	canvas_group.material.resource_local_to_scene=true
	canvas_group.material.shader.resource_local_to_scene=true
	dots = Node2D.new()
	add_child(dots)
	clicksense.mouse_entered.connect(mouse_in)
	clicksense.mouse_exited.connect(mouse_out)
	damage_taken.connect(call_stats_changed)
	healed.connect(call_stats_changed)
	resource_gained.connect(call_stats_changed)
	movement_gained.connect(call_stats_changed)
	pass

func takes_damage_type_ot(te:Autoload.damage_types):
	for dot:base_overtime_effect in dots.get_children():
		if dot.damage_type ==te:
			return true
	return false

func add_overtime_effect(effect:base_overtime_effect):
	#if dots.get_children().has(effect):
	for dot in dots.get_children():
		if dot.name==effect.name:
			print("returned")
			return false
	dots.add_child(effect)
	return true

func turn_over_time_effects():
	for ovt:base_overtime_effect in dots.get_children():
		if is_instance_valid(self):
			if is_instance_valid(ovt):
				await ovt.turn_effect(self)
	if is_instance_valid(self):
		return true

func activation_start():
	action_used=false
	quick_action_used=false
	pass

func turn_actions():
	await Util.wait_until(0.2)
	return true

func is_available():
	if exhaust_count<1 or action_used==true or quick_action_used or movement<max_movement or !alive:
		return false
	return true

func mark_for_heal():
	marked=true
	#material.set_shader_parameter("replacement_color",Color.BLUE)
	canvas_group.material.set_shader_parameter("outline_width",2)
	canvas_group.material.set_shader_parameter("outline_color",Color.GREEN) #Color.SKY_BLUE)

func marking():
	marked=true
	#material.set_shader_parameter("replacement_color",Color.BLUE)
	canvas_group.material.set_shader_parameter("outline_width",2)
	canvas_group.material.set_shader_parameter("outline_color",Color.RED)
	#material.set_shader_parameter("thickness",1.0)
	#material.set_shader_parameter("clr",Color.BLUE)
	#material.set_shader_parameter("type","Square")
	#modulate.r=5

func lose_mark():
	marked=false
	#material.set_shader_parameter("replacement_color",Color.BLACK)
	
	canvas_group.material.set_shader_parameter("outline_width",0)
	canvas_group.material.set_shader_parameter("outline_color",Color.BLACK)

	#material.set_shader_parameter("thickness",0.0)
	#material.set_shader_parameter("clr",Color.PURPLE)
	#material.set_shader_parameter("type","Disabled")
	modulate.r=1

func activation_ends():
	await turn_passive_effects()
	action_used=false
	quick_action_used=false
	gain_movement(max_movement-movement)
	#movement=max_movement
	exhaust(1)
	Autoload.current_map.activation_ended()
	return true
	pass

func teleport_to(dest:Vector2):
	global_position=dest
	pass

func move_to(destarr:Array[Vector2]):
	for dest in destarr:
		if movement<=0:
			return
		global_position=dest
		movement-=1

var data:base_unit_data=null
func spawn_data():
	z_index+=20
	if data!=null:
		return
	var datashower:base_unit_data=load("res://main/game/ui/unit_data.tscn").instantiate()
	data=datashower
	Autoload.ui_handler.add_child(data)
	data.show_data(self)
	#Autoload.current_map.add_child(data)
	pass

func remove_data():
	z_index-=20
	if data!=null:
		data.queue_free()
		data=null

func mouse_in():
	hovered=true
	spawn_data()
	#print("hover")

func mouse_out():
	remove_data()
	hovered=false

func exhaust(amount=1):
	exhaust_count-=1
	if exhaust_count<=0:
		modulate.g=0.8
	print(exhaust_count," ",name)

func gain_exhc_unlimited(amount=max_exhaust_count):
	exhaust_count+=amount
	#if exhaust_count>max_exhaust_count:
		#exhaust_count=max_exhaust_count
	if exhaust_count>0:
		modulate.g=1
		modulate.b=1

func gain_exhc(amount=max_exhaust_count):
	exhaust_count+=amount
	if exhaust_count>max_exhaust_count*2:
		exhaust_count=max_exhaust_count*2
	if exhaust_count>0:
		modulate.g=1
		modulate.b=1

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("select") and hovered:
		Autoload.ui_handler.select_target(self)

func check_if_ability_is_castable(ability:res_ability):
	if ability.resource_cost>resource:
		return false
	if ability.keywords.has(Autoload.keywords.quick):
		if action_used and quick_action_used:
			return false
	else:
		if action_used:
			return false
	return true
	pass

func get_available_abilities()->Array[res_ability]:
	var abs:=get_all_abilites(self)
	var returnabs:Array[res_ability]=[]
	for ab in abs:
		if check_if_ability_is_castable(ab):
			returnabs.append(ab)
	return returnabs


func get_all_abilites(trg:base_character=self)->Array[res_ability]:
	var abis:Array[res_ability]=[] #trg.character_sheet.abilities.duplicate()
	for item in trg.character_sheet.items:
		if item.ability!=null:
			abis.append(item.ability)
	abis +=trg.character_sheet.abilities.duplicate()
	return abis

func turn_passive_effects():
	if len(passives.get_children())==0:
		return
	for tpassive:base_passive in passives.get_children():
		await tpassive.turn_end(self)
	return true

func round_end_passive_effects():
	if len(passives.get_children())==0:
		return false
	for tpassive:base_passive in passives.get_children():
		if tpassive!=null:
			await tpassive.round_end(self)
	if is_instance_valid(self):
		return true
	
func round_ends():
	action_used=false
	#movement=max_movement
	gain_exhc(max_exhaust_count)
	#modulate.g=1
	#modulate.b=1
	if character_sheet.resource_type==Autoload.resource_types.energy:
		gain_resource(1)
	if character_sheet.resource_type==Autoload.resource_types.mana:
		if Util.dice(6)>3:
			gain_resource(1)
	if character_sheet.resource_type==Autoload.resource_types.rage:
		if Util.dice(20)==20:
			gain_resource(1)
	turn_ended.emit()
	if is_instance_valid(self):
		await round_end_passive_effects()
	if is_instance_valid(self):
		await turn_over_time_effects()
	if is_instance_valid(self):
		return true

func turn_starts():
	pass
	

func get_free_weapon_places()->Array[Marker2D]:
	var tmarkers:Array[Marker2D]=[]
	for mark in wmarkers:
		if len(mark.get_children())==0:
			tmarkers.append(mark)
	return tmarkers

func get_random_weapon_place()->Marker2D:
	if len(get_free_weapon_places())==0:
		return null
	return get_free_weapon_places().pick_random()

func get_weapon_place()->Marker2D:
	if len(get_free_weapon_places())==0:
		return null
	return get_free_weapon_places()[0]

func equip_armor(armor:res_item):
	for arm in armor_marker.get_children():
		arm.queue_free()
	if armor_marker==null or armor.texture==null:
		return
	var item_text=Sprite2D.new()
	item_text.use_parent_material=true
	item_text.texture=armor.texture
	armor_marker.add_child(item_text)
	#armor
	pass

func equip_helmet(helmet:res_item):
	for arm in helmet_marker.get_children():
		arm.queue_free()
	if helmet_marker==null or helmet.texture==null:
		return
	var item_text=Sprite2D.new()
	item_text.use_parent_material=true
	item_text.texture=helmet.texture
	helmet_marker.add_child(item_text)
	#armor
	pass

func clear_gear():
	for mark in wmarkers:
		for tc in mark.get_children():
			tc.queue_free()

func equip_items(items:Array[res_item]):
	for item in items:
		if item.item_type==item.item_types.weapon:
			if item.texture!=null:
				var placing =get_weapon_place() #get_weapon_place()
				if placing==null:
					return
				var item_text:=Sprite2D.new()
				#item_text.global_position=placing.global_position
				item_text.use_parent_material=true
				item_text.texture=item.texture
				placing.add_child(item_text)
				#canvas_group.add_child(item_text)
		if item.item_type==item.item_types.armor:
			equip_armor(item)
		if item.item_type==item.item_types.helmet:
			equip_helmet(item)

func set_up_char(tcs:res_entity=character_sheet,intoplay=false):
	if character_sheet!=tcs:
		character_sheet=tcs
	clear_gear()
	equip_items(tcs.items)
	if tcs.texture:
		sprite.texture=tcs.texture
	col_shape.scale= Vector2(tcs.size,tcs.size)
	max_health=tcs.resilience+tcs.strength/5+character_sheet.lvl/2
	damage_bonus_dice=0#int(tcs.strength/10)
	hit_bonus_dice=int(tcs.lvl/30)#+intP(tcs.dexterity/10)
	evasion=int(tcs.dexterity/20)-(tcs.size-1)
	#armor[0] +=int(tcs.strength/50)
	for res in character_sheet.resistances.keys():
		armor[res]+=character_sheet.resistances[res]+int(character_sheet.resilience/20)
	#ac=tcs.dexterity
	max_resource=2+int(tcs.lvl/5+tcs.wisdom/5+tcs.inteligence/5+tcs.charisma/5)
	#if tcs.resource_type==Autoload.resource_types.mana:
		#max_resource*=2
	max_movement=4+int(tcs.dexterity/5)+int(tcs.strength/15)
	for item in tcs.items:
		item.set_up(self)
	if Autoload.current_map!=null and intoplay:
		for tpassive in tcs.passives:
			var ps:base_passive=load(tpassive).instantiate()
			passives.add_child(ps)
			ps.set_up(self)
	movement=max_movement
	exhaust_count=max_exhaust_count
	if tcs.resource_type==Autoload.resource_types.rage:
		resource=0
	else:
		resource=max_resource
	health=max_health
	set_up_healthbars()

func get_resource_type_str()->String:
	return Autoload.resource_types.keys()[character_sheet.resource_type]

func use_resource(amount=1):
	resource-=amount
	if resource>max_resource:
		resource=max_resource
	if resource<0:
		resource=0
	if amount>0 and is_res_rage():
		rage_gained.emit()
	resource_gained.emit()
	stats_changed.emit()
	
func gain_resource(amount=1):
	resource+=amount
	if resource>max_resource:
		resource=max_resource
	if resource<0:
		resource=0
	if amount>0 and is_res_rage():
		rage_gained.emit()
	resource_gained.emit()
	stats_changed.emit()

func is_res_rage():
	if character_sheet.resource_type==Autoload.resource_types.rage:
		return true
	return false

func gain_rage(amount=1):
	if character_sheet.resource_type==Autoload.resource_types.rage:
		gain_resource(amount)

func spawn_text_ind(text:String, pos:Vector2):
	Util.spawn_text_ind(text,pos)
	#var thi:base_hit_indicator=load("res://main/game/ui/hit_indicator.tscn").instantiate()
	#Autoload.ui_handler.add_child(thi)
	#thi.display_text(text,pos) 
	#Autoload.current_map.add_child(thi)
	#Autoload.ui_handler.add_child(thi)
	#pos.y-=30

func spawn_hit_ind(dices:Array[int],pos:Vector2):
	var thi:base_hit_indicator=load("res://main/game/ui/hit_indicator.tscn").instantiate()
	#Autoload.current_map.add_child(thi)
	Autoload.ui_handler.add_child(thi)
	thi.display_hit(dices,pos) 
	#pos.y-=30

func heal_action(target:base_character,ability:res_ability):
	#resource-=ability.resource_cost
	use_resource(ability.resource_cost)
	if !ability.keywords.has(Autoload.keywords.quick):
		action_used=true
	else:
		if quick_action_used:
			action_used=true
		quick_action_used=true
	var cas:=Autoload.current_map.get_target_in_range(target.global_position,ability.radious,team)
	for ttarget in cas:
		var hit:Array[int]=Util.roll_hit(calc_stat_bonus(ability.primary_stat)+ability.hit_bonus+hit_bonus_dice,6,2)
		if Util.calc_dice_result(hit)>=4:
			var crit_bonus:int=0
			if Util.is_crit(hit,6):
				crit_bonus+=ability.crit_bonus_dice
				spawn_text_ind("critiacal",self.global_position)
			var ot:=ability.get_overtime_effect()
			if ot!=null:
				ttarget.add_overtime_effect(ot)
			if ttarget.health>=ttarget.max_health:
				continue
			var theal_dices=await Util.roll_hit_vis(ability.damage_bonus+crit_bonus+damage_bonus_dice,ability.sides,ability.dices+calc_extra_damage_dice(ability),ttarget.global_position,2,ability.damage_type)
			var theal = Util.calc_dice_result(theal_dices)
			theal+=calc_stat_bonus(ability.primary_stat,5)
			ttarget.take_heal(theal)
			#print("healed",ttarget.health)
			#print(tdamage_dices," damage",)
			#spawn_hit_ind(theal_dices,ttarget.global_position)
		else:
			#print("evaded")
			spawn_text_ind("miss",ttarget.global_position)
			ttarget.evaded.emit()
			#activation_ends()
	return true

func evocation_action(target:base_character,ability:res_ability):
	var hit:Array[int]=Util.roll_hit(calc_stat_bonus(ability.primary_stat)+ability.hit_bonus+hit_bonus_dice,6,2)
	#resource-=ability.resource_cost
	use_resource(ability.resource_cost)
	if !ability.keywords.has(Autoload.keywords.quick):
		action_used=true
	else:
		if quick_action_used:
			action_used=true
		quick_action_used=true
	var cas:=Autoload.current_map.get_target_in_range(target.global_position,ability.radious,team)
	for ttarget in cas:
		if ttarget.resource>=ttarget.max_resource:
			continue
		if Util.calc_dice_result(hit)>=6:
			#var rh=Util.calc_dice_result(Util.roll_hit(ability.damage_bonus,ability.sides,ability.dices))
			var rh=Util.calc_dice_result(await Util.roll_hit_vis(calc_stat_bonus(ability.primary_stat)+ability.damage_bonus,ability.sides,ability.dices+calc_extra_damage_dice(ability),target.global_position,ability.damage_type))
			ttarget.gain_resource(rh)
			spawn_text_ind(str(rh)+" "+ Autoload.ui_handler.get_res_name(character_sheet.resource_type)+" gained",global_position)
			return true
		else:
			#print("evaded")
			spawn_text_ind("miss",ttarget.global_position)
			ttarget.evaded.emit()
			#activation_ends()
			return false

func sablon_action(target:base_character,ability:res_ability,exfunc,succtext:String):
	#resource-=ability.resource_cost
	use_resource(ability.resource_cost)
	if !ability.keywords.has(Autoload.keywords.quick):
		action_used=true
	else:
		if quick_action_used:
			action_used=true
		quick_action_used=true
	var cas:=Autoload.current_map.get_target_in_range(target.global_position,ability.radious,-1)
	for ttarget in cas:
		#ttarget
		var hit:Array[int]= await Util.roll_hit_vis(calc_stat_bonus(ability.primary_stat)+ability.hit_bonus+hit_bonus_dice,6,2,ttarget.global_position,ability.damage_type)
		if Util.calc_dice_result(hit)>=6 or !ttarget.alive:
			var crit_bonus:int=0
			if Util.is_crit(hit,6):
				crit_bonus+=ability.crit_bonus_dice
				spawn_text_ind("critiacal",self.global_position)
			##roll damage
			#print(tdamage_dices," damage",)
			#var tresult_dices=Util.roll_hit(ability.damage_bonus+crit_bonus+damage_bonus_dice-ttarget.armor,ability.sides,ability.dices)
			var tresult_dices= await Util.roll_hit_vis(calc_stat_bonus(ability.primary_stat)+ability.damage_bonus+damage_bonus_dice,ability.sides,ability.dices+crit_bonus+calc_extra_damage_dice(ability),ttarget.global_position,ability.damage_type)
			var tresult = Util.calc_dice_result(tresult_dices)
			#ttarget.callv(exfunc,[tresult])
			ttarget[exfunc].call(tresult)
			#exfunc.call(tresult)
			spawn_text_ind(str(tresult)+succtext, ttarget.global_position)
			##spawn_text_ind(succtext [tresult], ttarget.global_position)
			#spawn_text_ind("helo",ttarget.global_position)
		else:
			#print("evaded")
			spawn_text_ind("miss",ttarget.global_position)
			ttarget.evaded.emit()
			#activation_ends()
	return true

func summon_action(target:base_character,ability:res_ability):
	#resource-=ability.resource_cost
	use_resource(ability.resource_cost)
	if !ability.keywords.has(Autoload.keywords.quick):
		action_used=true
	else:
		if quick_action_used:
			action_used=true
		quick_action_used=true
	var cas:=Autoload.current_map.get_target_in_range(target.global_position,ability.radious,-1)
	for ttarget in cas:
		#ttarget
		var hit:Array[int]= await Util.roll_hit_vis(calc_stat_bonus(ability.primary_stat)+ability.hit_bonus+hit_bonus_dice,6,2,ttarget.global_position,ability.damage_type)
		if Util.calc_dice_result(hit)>=6 or !ttarget.alive:
			var crit_bonus:int=0
			if Util.is_crit(hit,6):
				crit_bonus+=ability.crit_bonus_dice
				spawn_text_ind("critiacal",self.global_position)
			##roll damage
			#print(tdamage_dices," damage",)
			#var tresult_dices=Util.roll_hit(ability.damage_bonus+crit_bonus+damage_bonus_dice-ttarget.armor,ability.sides,ability.dices)
			var tresult_dices= await Util.roll_hit_vis(calc_stat_bonus(ability.primary_stat)+ability.damage_bonus+damage_bonus_dice,ability.sides,ability.dices+calc_extra_damage_dice(ability)+crit_bonus,ttarget.global_position,ability.damage_type)
			var tresult = Util.calc_dice_result(tresult_dices)
			ability.spawn_summonable(self,tresult)
			#ttarget.callv(exfunc,[tresult])
			#ttarget[exfunc].call(tresult)
			#exfunc.call(tresult)
			spawn_text_ind("summon",global_position)#str(tresult)+succtext, ttarget.global_position)
			##spawn_text_ind(succtext [tresult], ttarget.global_position)
			#spawn_text_ind("helo",ttarget.global_position)
		else:
			#print("evaded")
			spawn_text_ind("miss",ttarget.global_position)
			ttarget.evaded.emit()
			#activation_ends()
	return true


#func gain_movement_action(target:base_character,ability:res_ability):
	#target.gain_movement()
	pass

func gain_movement(amount):
	if amount<0:
		return
	movement+=amount
	if movement>max_movement*2:
		movement=max_movement*2
	movement_gained.emit()

func use_action(target:base_character,ability:res_ability):
	if global_position.x>target.global_position.x:
		canvas_group.scale.x=-1
	elif global_position.x<target.global_position.x:
		canvas_group.scale.x=1
	if ability.keywords.has(Autoload.keywords.healing):
		await heal_action(target,ability)
	if ability.keywords.has(Autoload.keywords.res_regeneration):
		await evocation_action(target,ability)
	if ability.keywords.has(Autoload.keywords.gain_movement):
		await sablon_action(target,ability,"gain_movement"," movement gained")
	if ability.keywords.has(Autoload.keywords.summon):
		#ability.spawn_summonable(self)
		await summon_action(target,ability)
		#await sablon_action(target,ability)
	return true



#func summon_thing(amount:int=0):
	
func calc_extra_damage_dice(tability:res_ability):
	return calc_stat_bonus(tability.primary_stat,tability.stat_efficiency)


func calc_stat_bonus(tstat:Autoload.stats,tper=10)->int:
	var fstat=Autoload.stats.keys()[tstat]
	return int(character_sheet[fstat]/tper)

func attack(target:base_character,ability:res_ability):
	if global_position.x>target.global_position.x:
		canvas_group.scale.x=-1
	elif global_position.x<target.global_position.x:
		canvas_group.scale.x=1
	
	var temp_hit_bonus=0
	if (action_used or quick_action_used) and !dual_wielder:
		temp_hit_bonus=-1
	if !ability.keywords.has(Autoload.keywords.attack):
		await use_action(target,ability)
		return false
	##roll if target is hit or not
	if ability.resource_cost>resource:
		return false
	attacked.emit()
	#resource-=ability.resource_cost
	use_resource(ability.resource_cost)
	if !ability.keywords.has(Autoload.keywords.quick):
		action_used=true
	else:
		if quick_action_used:
			action_used=true
		quick_action_used=true
	if ability.keywords.has(Autoload.keywords.slow):
		action_used=true
		quick_action_used=true
	var cas:=Autoload.current_map.get_target_in_range(target.global_position,ability.radious,-1)
	var rollspeed=1
	if len(cas)>1 or ability.keywords.has(Autoload.keywords.quick):
		rollspeed=2
	for ttarget in cas:
		#ttarget
		if ttarget==null or ttarget==self:
			continue
		var hit:Array[int]=await Util.roll_hit_vis(temp_hit_bonus+ calc_stat_bonus(ability.primary_stat)+ability.hit_bonus+hit_bonus_dice-ttarget.evasion,6,2,ttarget.global_position,2,ability.damage_type)
		if ttarget==null or ttarget==self:
			continue
		if !ttarget.alive or Util.calc_dice_result(hit)>=7:
			#if !(Util.calc_dice_result(hit)>=6):
				#continue
			if ttarget==null:
				continue
			enemy_hitted.emit(ttarget)
			var crit_bonus:int=0
			if Util.is_crit(hit,6):
				crit_bonus+=ability.crit_bonus_dice
				#if ttarget==target:
				critikal_attacked.emit(target)
				spawn_text_ind("critiacal",self.global_position)
				gain_rage(1)
			##roll damage
			#print(tdamage_dices," damage",)
			var ot:=ability.get_overtime_effect()
			if ot!=null:
				ttarget.add_overtime_effect(ot)
			if ability.keywords.has(Autoload.keywords.stun):
				target.exhaust(1+crit_bonus)
			#var tdamage_dices=Util.roll_hit(calc_stat_bonus(ability.primary_stat)+ability.damage_bonus+crit_bonus+damage_bonus_dice-ttarget.armor,ability.sides,ability.dices)
			var tdamage_dices: = await Util.roll_hit_vis(ability.damage_bonus+damage_bonus_dice,ability.sides,ability.dices+crit_bonus+calc_extra_damage_dice(ability),ttarget.global_position,rollspeed,ability.damage_type)
			var tdamage = Util.calc_dice_result(tdamage_dices)
			#if ability.damage_type==Autoload.damage_types.physical:
				#tdamage-=ttarget.armor[ability.damage_type]
			#tdamage+=calc_stat_bonus(ability.primary_stat,5)
			if ttarget==null:
				continue
			#print(ability.damage_type,ttarget.armor,tdamage,"damage things")
			tdamage=clamp(tdamage,1, 999999)
			ttarget.take_damage(tdamage,ability.damage_type)
			if target==ttarget:
				target.got_hit.emit(self)
				if ability.range==1:
					target.got_hit_melee.emit(self)
			#spawn_text_ind(str(tdamage),ttarget.global_position)
			#spawn_hit_ind(tdamage_dices,ttarget.global_position)
			#if Util.dice(tdamage)>1:
			if ttarget==target and ability.radious<1:
				gain_rage(1+int(tdamage/10))
		else:
			#print("evaded")
			attack_missed.emit(ttarget)
			spawn_text_ind("miss",ttarget.global_position)
			ttarget.evaded.emit(self)
			#activation_ends()
		#return false
	return true
	pass

func take_heal(theal):
	#if health>=max_health:
		#return
	if theal+health>max_health:
		theal=max_health-health
	health+=clamp(theal,0,9999)
	spawn_text_ind(str(theal),global_position)
	if health>max_health:
		health=max_health
		over_healed.emit()
	if alive==false and health>0:
		alive=true
		z_index=10
		canvas_group.rotation_degrees=0
	stats_changed.emit()
	healed.emit()

func take_damage(sdamage:int,type:Autoload.damage_types):#=Autoload.damage_types.physical):
	var armorcalc=randi_range(armor[type]/3,armor[type])
	#var startdmg=
	var damage=sdamage-armorcalc #randi_range(0,armor[type])
	damage=clamp(damage,0,9999999)#max_health)
	if damage==null or damage==0:
		spawn_text_ind("blocked",global_position)
		stats_changed.emit()
		return false
	health-=damage
	if is_res_rage():
		gain_rage(int(damage/5))
	damage_taken.emit(damage)
	if damage>0:
		if armorcalc>0:
			spawn_text_ind(str(sdamage)+"-"+str(armorcalc)+"="+str(damage),global_position)
		else:
			spawn_text_ind(str(damage),global_position)
	if health<=0:
		death()
	stats_changed.emit()
	return true

func check_to_remove():
	if health<-max_health*0.9:
		var tile =Autoload.current_map.get_selected_mark_tile(global_position)
		Autoload.current_map.tilemarkers.set_cell(tile,0,Vector2i(0,0))
		queue_free()

func remove_self():
	var tile =Autoload.current_map.get_selected_mark_tile(global_position)
	Autoload.current_map.tilemarkers.set_cell(tile,0,Vector2i(0,0))
	queue_free()


func death():
	alive=false
	activation_ends()
	#hide()
	canvas_group.rotation_degrees=90
	z_index=9
	dies.emit()
	#await Util.wait_until(0.1)
	#if health<-max_health*0.9:
		
	
