extends Resource
class_name res_ability

## for every extra spelllot tier it consumes gets an extra dice for the final calc

@export var name:String="Ability"
@export var resource_cost:int=0
@export var hit_bonus=0
@export var damage_bonus=0
@export_range(0,36) var range:int=1
@export var primary_stat:Autoload.stats
@export_range(0,36) var radious:int=0
@export var dices:int=1
@export var sides:int=6
@export var crit_bonus_dice=1
@export var damage_type:Autoload.damage_types=0
@export var keywords:Array[Autoload.keywords]=[0]
@export_file("*.tscn") var overtime_effect=""
@export_file("*.tscn") var summonable=""
@export_file("*.tscn") var castable=""
#@export var advantage:int=0

func get_overtime_effect()->base_overtime_effect:
	if overtime_effect=="":
		return null
	var pt:base_overtime_effect=load(overtime_effect).instantiate()
	return pt

func get_castable()->Node2D:
	if castable=="":
		return null
	var pt:Node2D=load(castable).instantiate()
	return pt

func get_summonable()->base_character:
	if summonable=="":
		return null
	var pt:base_character=load(summonable).instantiate()
	return pt
