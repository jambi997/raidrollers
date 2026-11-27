extends Control

class_name ui_character_sheet
@export var charmarker:Marker2D
@export var infocontainer:GridContainer
@export var ability_select_button:Button
@export var ability_selector_container:GridContainer
@onready var selector=load("res://main/game/ui/select_container.tscn")

func clean():
	for kids in get_children():
		if kids is CanvasLayer:
			continue
		for grandkids in kids.get_children():
			grandkids.queue_free()

func select_ability(ta:res_ability,char:res_entity):
	var selected_ability=ta #abilities.pick_random()
	char.cclass.ability_pool.erase(selected_ability)
	char.abilities.append(selected_ability)
	char.skill_point-=1
	if char.skill_point<1:
		ability_select_button.hide()
	for child in ability_selector_container.get_children():
		child.queue_free()
	ability_selector_container.hide()

func present_ability_options(char:res_entity):
	var abilities=[]
	var abpool=char.cclass.ability_pool.duplicate()
	ability_selector_container.show()
	#for i in 3:
	for i in clamp(3,0,len(abpool)):
		var ab = abpool.pick_random()
		abpool.erase(ab)
		abilities.append(ab)
		var tselector:ui_selector=selector.instantiate()
		tselector.select_button.pressed.connect(select_ability.bind(ab,char))
		ability_selector_container.add_child(tselector)
		tselector.display_ability_selector(ab,char)
	#var selected_ability#=abilities.pick_random()
	#char.cclass.ability_pool.erase(selected_ability)
	#char.abilities.append(selected_ability)
		
var dchar:res_entity
func display_character(charsheet:res_entity):
	clean()
	var char:base_character= charsheet.get_body()
	dchar=charsheet
	char.scale*=3
	if charsheet.skill_point>0:
		ability_select_button.show()
	else:
		ability_select_button.hide()
	char.set_up_char(charsheet)
	charmarker.add_child(char)
	var charname=Label.new()
	charname.text=charsheet.name
	if charsheet.cclass!=null:
		charname.text+="\n"+charsheet.cclass.name
	infocontainer.add_child(charname)
	var detaillabel=Label.new()
	var display_stats:=["lvl"]+Autoload.stats.keys()
	for stat in display_stats:
		detaillabel.text+=stat+" "+ str(charsheet[stat])+"\n"
	infocontainer.add_child(detaillabel)


func _on_ability_select_pressed() -> void:
	present_ability_options(dchar)
	print("helo")
	pass # Replace with function body.
