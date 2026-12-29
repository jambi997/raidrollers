extends Resource
class_name res_subclass
@export var name:String
@export var available_abilities:Array[res_ability]

@export var abilities:Array[res_ability]
@export_file("*.tscn") var passives:Array[String]

@export var strength:int=0
@export var dexterity:int=0
@export var resilience:int=0
@export var wisdom:int=0
@export var inteligence:int=0
@export var charisma:int=0
