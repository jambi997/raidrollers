extends PanelContainer
class_name ui_selector
@export var title:Label
@export var text:Label
@export var select_button:Button
@onready var abbutton=preload("res://main/game/ui/abilty_button.tscn")
@export var betweennode:GridContainer
# Called when the node enters the scene tree for the first time.
#func display_info(title,)
signal done

func display_subclass_selector(subclass:res_subclass,tchar:res_entity,tchar2:base_character):
	title.text=subclass.name
	text.text=""
	for tability in subclass.abilities:
		var tabutton:ui_ability_button =abbutton.instantiate() 
		tabutton.set_up(tability,tchar2)
		#tabutton.scale=Vector2(4,4)
		betweennode.add_child(tabutton)
	for tpassive in subclass.passives:
		var tppassive:base_passive = load(tpassive).instantiate()
		text.text+=tppassive.name+"\n"
	for stat in Autoload.stats.keys():
		if subclass[stat]!=0:
			if subclass[stat]>0:
				text.text+="+"
			else:
				text.text+="-"
			text.text+=str(subclass[stat])+" "+stat+"\n"

func display_passive_selector(tpassive:base_passive,tchar:res_entity):
	title.text=tpassive.name
	text.text=tpassive.details

func display_ability_selector(tability:res_ability,tchar:res_entity,tchar2:base_character):
	var tabutton:ui_ability_button =abbutton.instantiate() 
	tabutton.set_up(tability,tchar2)
	#tabutton.scale=Vector2(4,4)
	betweennode.add_child(tabutton)
	#title.text = tability.name
	title.hide()
	text.text=""
	text.hide()
	#for kw in tability.keywords:
		#text.text+=Autoload.keywords.keys()[kw]+"\n"
	#text.text+="primary stat: "+Autoload.stats.keys()[tability.primary_stat]+"\n"
	#if tability.range>1:
		#text.text+="range: " +str(tability.range)+"\n"
	#if tability.radious>0:
		#text.text+="radious: "+str(tability.radious)+"\n"
	#if tability.resource_cost>0:
		#text.text+="cost: "+str(tability.resource_cost) +"\n"
	#if tability.hit_bonus!=0:
		#text.text+="hit dice +"+str(tability.hit_bonus)+"\n"
	#text.text+="attack dice: "+str(tability.dices)+"d"+str(tability.sides)
	#if tability.damage_bonus>0:
		#text.text +=" + "+str(tability.damage_bonus)+"d"+str(tability.sides)
	#text.text +="\n"
	#if tability.crit_bonus_dice!=1:
		#text.text+="crit bonus: " +str(tability.crit_bonus_dice)
	#await done
	#return tability

func _on_button_pressed() -> void:
	done.emit()
	pass # Replace with function body.
