extends Resource
class_name res_subclass
@export var name:String
@export var available_abilities:Array[res_ability]

@export var abilities:Array[res_ability]
@export_file("*.tscn") var passives:Array[String]
