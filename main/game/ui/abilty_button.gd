extends Control
class_name ui_ability_button
@export var button:Button
@export var dice_roller:DiceRollerControl
@export var adv_roller:DiceRollerControl
@export var dices:Control
@export var animation_player:AnimationPlayer
@export var dbonuslabel:Label
@export var costlabel:Label
@export var icon_grid:GridContainer
@export var text_grid:GridContainer
@export var textdump:Label
var ability:res_ability

var button_icons={
	"strength":"res://art/icons/str.png",
	"dexterity":"res://art/icons/dex.png",
	"resilience":"res://art/icons/res.png",
	"inteligence":"res://art/icons/int.png",
	"wisdom":"res://art/icons/wisd.png",
	"charisma":"res://art/icons/ch.png"
}

var keyword_icons={
	##target attack
	attack="",
	##heals friendly
	healing="res://art/icons/healing.png",
	##can be used after a successfull attack as an extra
	quick="res://art/icons/quick.png",
	###turn ends after its used
	slow="res://art/icons/slow.png",
	teleport="",
	stealth="",
	res_regeneration="res://art/icons/evocation.png",
	gain_movement="res://art/icons/movement.png",
	stun="res://art/icons/stun.png",
	summon="res://art/icons/summon.png"
}

func _ready() -> void:
	#var human :base_character=load("res://main/game/units/heroes/human.tscn").instantiate()
	#human.set_up_char(load("res://main/resources/units/bandits/bandit_assassin.tres"))
	#set_up(load("res://main/resources/abilities/smite.tres"),human)
	
	dice_roller.roll()
	#if ability.damage_bonus!=0:
	adv_roller.roll()
# Called when the node enters the scene tree for the first time.

func set_up_icon(ticon:Texture,tooltip=""):
	if ticon==null:
		return null
	var icon=TextureRect.new()
	icon.texture=ticon
	icon.tooltip_text=tooltip
	icon_grid.add_child(icon)
	return icon

func set_up_icons(tability:res_ability,char:base_character):
	var tstatstr=Autoload.stats.keys()[tability.primary_stat]
	if ability.resource_cost==0:
		costlabel.queue_free()
	else:
		costlabel.text="cost: "+str(ability.resource_cost)
	set_up_icon(load(button_icons[tstatstr]),tstatstr)
	for keyword in tability.keywords:
		var tk= Autoload.keywords.keys()[keyword]
		set_up_icon(load(keyword_icons[tk]),tk)
		pass
	var to = tability.get_overtime_effect()
	if to!=null:
		var icon = TextureRect.new()
		if to.icon!=null:
			icon.texture=to.icon
			icon.tooltip_text=to.name
		icon_grid.add_child(icon)
	
	textdump.text=""
	if ability.range==0:
		textdump.text+="selfcast"
	if ability.range>1:
		textdump.text+="range: "+str(ability.range)+""
	if ability.range==1:
		textdump.text+="melee"
	if ability.radious>0:
		textdump.text+=", radious: "+str(ability.radious)
	if ability.crit_bonus_dice>1:
		textdump.text+=", critd: "+ str(ability.crit_bonus_dice)
	pass

func set_up(tability:res_ability,char:base_character):
	ability=tability
	set_up_icons(tability,char)
	button.text=tability.name
	var hbonus = tability.hit_bonus
	var dbonus= tability.damage_bonus+char.damage_bonus_dice
	var dadvantage=true
	var char_adv=char.calc_stat_bonus(tability.primary_stat)+char.hit_bonus_dice
	hbonus+=char_adv
	#if dbonus<0:
		#dadvantage=false
		#dbonus*=-1
	if hbonus==0:
		animation_player.play("normal")
	if hbonus>0:
		animation_player.play("advantage")
	if hbonus<0:
		hbonus*=-1
		#advantage=false
		animation_player.play("disadvantage")
		#dices.scale.x=-1
	for i in 2+hbonus:
		var dice=Util.create_dice(6,tability.damage_type)
		dice_roller.dice_set.append(dice)
	for i in tability.dices+char.calc_extra_damage_dice(tability):#hbonus:
		var dice2=Util.create_dice(tability.sides,tability.damage_type)
		adv_roller.dice_set.append(dice2)
	##TODO: add damage roll advantages to the advroller(also rename this) pol, color them slighly differently
	dbonuslabel.text=""
	if dbonus!=0:
		if dbonus>0:
			dbonuslabel.text+="+"
		dbonuslabel.text+=str(dbonus)+"d"
		#for i in dbonus:
			#var dice2=Util.create_dice(tability.sides,tability.damage_type)
			##dice2.color.b=1.5
			#dice2.color.a=0.1
			#adv_roller.dice_set.append(dice2)
	#for i in tability
	dice_roller.set_up()
	adv_roller.set_up()
	pass


func _on_timer_timeout() -> void:
	dice_roller.quick_roll()
	#if ability.damage_bonus!=0:
	adv_roller.quick_roll()
	pass # Replace with function body.
