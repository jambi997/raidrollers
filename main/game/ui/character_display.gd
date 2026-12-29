extends Control

class_name ui_character_sheet
@export var charmarker:Marker2D
@export var infocontainer:GridContainer
@export var ability_select_button:Button
@export var item_grid:GridContainer
#@export var passive_select_button:Button
@export var ability_selector_container:GridContainer
@onready var selector=load("res://main/game/ui/select_container.tscn")
var dchar:res_entity
var achar:base_character

func clean():
	for kids in get_children():
		if kids is CanvasLayer:
			continue
		for grandkids in kids.get_children():
			grandkids.queue_free()

func get_available_abilitites(char:res_entity):
	var tclass:res_class=load(char.cclass.resource_path)
	print("ho ",char.cclass.resource_path," hey")
	var bchar:base_character=charmarker.get_children().pick_random()
	var return_abs:Array[res_ability]
	for tability in tclass.ability_pool:
		if tability.resource_cost<=bchar.max_resource:
			var hasability=false
			for tability2 in char.abilities:
				if tability2.name==tability.name:
					hasability=true
			if !hasability:
				return_abs.append(tability)
	return return_abs

func get_available_passives(char:res_entity):
	var tclass:res_class=load(char.cclass.resource_path)
	var returnpassives:Array[String]=[]
	for tpass in tclass.passive_pool:
		if !char.passives.has(tpass):
			returnpassives.append(tpass)
	return returnpassives

func select_ability(ta:res_ability,char:res_entity):
	var selected_ability=ta #abilities.pick_random()
	char.cclass.ability_pool.erase(selected_ability)
	char.abilities.append(selected_ability)
	char.skill_point-=1
	if char.skill_point<1 and char.passive_point<1 and char.subclass_point<1:
		ability_select_button.hide()
	for child in ability_selector_container.get_children():
		child.queue_free()
	ability_selector_container.hide()
	Autoload.blockesc=false

func select_passive(tb:String,char:res_entity):
	var selected_passive=tb
	char.cclass.passive_pool.erase(selected_passive)
	char.passives.append(selected_passive)
	char.passive_point-=1
	if char.skill_point<1 and char.passive_point<1 and char.subclass_point<1:
		ability_select_button.hide()
	for child in ability_selector_container.get_children():
		child.queue_free()
	ability_selector_container.hide()
	Autoload.blockesc=false
	pass

func select_subclass(ts:res_subclass,char:res_entity):
	var selected_subclass:res_subclass=ts
	#char.cl
	char.subclass_point-=1
	for ab in selected_subclass.abilities:
		char.abilities.append(ab)
	for pv in selected_subclass.passives:
		char.passives.append(pv)
	if char.skill_point<1 and char.passive_point<1 and char.subclass_point<1:
		ability_select_button.hide()
	for child in ability_selector_container.get_children():
		child.queue_free()
	for tstat in Autoload.stats.keys():
		char[tstat]+=ts[tstat]
	ability_selector_container.hide()
	Autoload.blockesc=false

func present_subclass_options(char:res_entity):
	if Autoload.blockesc:
		return
	var subclasses=[]
	var subclasspool=char.cclass.available_subclasses
	if len(subclasspool)<=0:
		ability_select_button.hide()
		return
	ability_selector_container.show()
	Autoload.blockesc=true
	var am =3
	for i in clamp(am,0,len(subclasspool)):
		var pb =subclasspool.pick_random()
		subclasspool.erase(pb)
		subclasses.append(pb)
		var tselector:ui_selector=selector.instantiate()
		tselector.select_button.pressed.connect(select_subclass.bind(pb,char))
		ability_selector_container.add_child(tselector)
		tselector.display_subclass_selector(pb,char,achar)
		
func present_passive_options(char:res_entity):
	if Autoload.blockesc:
		return
	var passives=[]
	var passivepool=get_available_passives(char)
	if len(passivepool)<=0:
		ability_select_button.hide()
		return
	ability_selector_container.show()
	Autoload.blockesc=true
	var am =3
	if char.lvl>10:
		am=6
	for i in clamp(am,0,len(passivepool)):
		var pb:String=passivepool.pick_random()
		var loaded_passive:base_passive=load(pb).instantiate()
		passivepool.erase(pb)
		passives.append(pb)
		var tselector:ui_selector=selector.instantiate()
		tselector.select_button.pressed.connect(select_passive.bind(pb,char))
		ability_selector_container.add_child(tselector)
		tselector.display_passive_selector(loaded_passive,char)
	pass

func present_ability_options(char:res_entity):
	if Autoload.blockesc:
		return
	var abilities=[]
	#var abpool=char.cclass.ability_pool.duplicate()
	var abpool=get_available_abilitites(char)
	if len(abpool)<=0:
		ability_select_button.hide()
		return
	ability_selector_container.show()
	Autoload.blockesc=true
	var am =3
	if char.lvl>10:
		am=6
	for i in clamp(am,0,len(abpool)):
		var ab = abpool.pick_random()
		abpool.erase(ab)
		abilities.append(ab)
		var tselector:ui_selector=selector.instantiate()
		tselector.select_button.pressed.connect(select_ability.bind(ab,char))
		ability_selector_container.add_child(tselector)
		tselector.display_ability_selector(ab,char,achar)
	#var selected_ability#=abilities.pick_random()
	#char.cclass.ability_pool.erase(selected_ability)
	#char.abilities.append(selected_ability)
		
		
func add_attr_button(tname:String,charsheet:res_entity):
	var button:=Button.new()
	button.text="+"
	button.custom_maximum_size.y=15
	button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	button.mouse_filter=Control.MOUSE_FILTER_PASS
	button.pressed.connect(charsheet.gain_stat_from_apoint.bind(tname))
	button.pressed.connect(display_character.bind(charsheet))
	return button
	pass
		
func display_items(items:Array[res_item]):
	pass
		
func display_character(charsheet:res_entity):
	clean()
	var char:base_character= charsheet.get_body()
	achar=char
	dchar=charsheet
	char.scale*=3
	if charsheet.skill_point>0 or charsheet.passive_point>0 or charsheet.subclass_point>0:
		ability_select_button.show()
	else:
		ability_select_button.hide()
	char.set_up_char(charsheet)
	charmarker.add_child(char)
	var charname:=Label.new()
	charname.text=charsheet.name
	if charsheet.cclass!=null:
		charname.text+="\n"+charsheet.cclass.name
	infocontainer.add_child(charname)
	var detaillabel=Label.new()
	infocontainer.add_child(detaillabel)
	var display_stats0=["health"]
	for stat in display_stats0:
		detaillabel.text+=stat+" "+ str(char[stat])#+"\n"
		#if stat!=display_stats0[len(display_stats0)-1]:
		detaillabel.text+="\n"
	detaillabel.text+= Autoload.ui_handler.get_res_name(charsheet.resource_type)+": "+str(char.max_resource)+"\n"
	var display_stats1:=["lvl"]
	var display_stats2:=Autoload.stats.keys()
	for stat in display_stats1:
		detaillabel.text+=stat+" "+ str(charsheet[stat])#+"\n"
		if stat!=display_stats1[len(display_stats1)-1]:
			detaillabel.text+="\n"
	var cont=GridContainer.new()
	cont.add_theme_constant_override("v_separation",0)
	infocontainer.add_child(cont)
	for stat in display_stats2:
		var stat_lbl=Label.new()
		stat_lbl.text+=stat+" "+ str(charsheet[stat])
		cont.add_child(stat_lbl)
		#detaillabel.text+=stat+" "+ str(charsheet[stat])+"\n"
		if charsheet.atribute_point>0:
			cont.columns=2
			var btn= add_attr_button(stat,charsheet)
			cont.add_child(btn)


func _on_ability_select_pressed() -> void:
	if dchar.subclass_point>0:
		present_subclass_options(dchar)
	if dchar.skill_point>0:
		present_ability_options(dchar)
		return
	elif dchar.passive_point>0:
		present_passive_options(dchar)
		return
	else:
		ability_select_button.hide()
	print("helo")
	pass # Replace with function body.
