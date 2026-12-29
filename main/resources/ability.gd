extends Resource
class_name res_ability

## for every extra spelllot tier it consumes gets an extra dice for the final calc

@export var name:String="Ability"
@export var resource_cost:int=0
@export var hit_bonus=0
@export var damage_bonus=0
@export_range(0,36) var range:int=1
@export var primary_stat:Autoload.stats
@export var stat_efficiency:int=15
@export_range(0,36) var radious:int=0
@export var dices:int=1
@export var sides:int=6
@export var crit_bonus_dice=1
@export var damage_type:Autoload.damage_types=0
@export var keywords:Array[Autoload.keywords]=[0]
@export_file("*.tscn") var overtime_effect=""
#@export_file("*.tscn") var summonable=""
@export var summonable:res_entity=null
@export_file("*.tscn") var castable=""
#@export var advantage:int=0


##bug: when in inventory passive round start thing spawn
func spawn_summonable(summoner:base_character,bonushealth=0):
	#var sp:=get_summonable()
	var mob:base_character =Autoload.current_map.spawn_a_mob(summonable,summoner.team)
	mob.max_health+=bonushealth/3
	mob.health=mob.max_health
	pass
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
	if summonable==null:
		return null
	var pt:base_character=load(summonable.body).instantiate()
	pt.set_up_char(summonable)
	return pt
