extends Resource
class_name res_race

@export var name:String="race"
@export var strength:int=0
@export var dexterity:int=0
@export var resilience:int=0
@export var wisdom:int=0
@export var inteligence:int=0
@export var charisma:int=0
#@export var size:int=0
@export_file("*.tscn") var body

@export var resistances:Dictionary[Autoload.damage_types,int]={
	0:0,
	1:0,
	2:0,
	3:0,
	4:0,
	5:0,
	6:0,
	7:0
}
@export var textures:Array[Texture]
