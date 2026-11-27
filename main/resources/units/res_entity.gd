extends Resource
class_name res_entity

@export var name:String="Unnamed"
@export var cclass:res_class
@export var abilities:Array[res_ability]=[]
#@export var max_health:int=10
@export var lvl=1
var xp =0
@export var resource_type:Autoload.resource_types
@export var strength:int=1
@export var dexterity:int=1
@export var resilience:int=1
@export var wisdom:int=1
@export var inteligence:int=1
@export var charisma:int=1
@export var size:int=1
@export var items:Array[res_item]=[]
@export_file("*.tscn") var body
@export var texture:Texture
var weapon_limit=2
var armor_limit=1
var trinket_limit=3
var consumable_limit=2
var skill_point=0
var atribute_point=0


func get_body()->base_character:
	return load(body).instantiate()

func lvl_up(amount):
	lvl+=1
	if lvl%2==0:
		skill_point+=1
	else:
		atribute_point+=1

func gain_xp(amount:int):
	xp+=amount
	var lvl_limit=lvl*10
	print("xp gained",xp, " lvl ",lvl)
	if xp>lvl_limit:
		lvl_up(1)
		#xp/=2
		xp-=lvl_limit
		gain_xp(xp)
