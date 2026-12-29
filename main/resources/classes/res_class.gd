extends Resource
class_name res_class
@export var name:String
@export var resource_type:Autoload.resource_types
@export var available_subclasses:Array[res_subclass]
@export var ability_pool:Array[res_ability]
@export_file("*.tscn") var passive_pool:Array[String]
@export var starting_equipment:Array[res_item]
#@export var class_textures:Array[Texture]
@export var primary_stats:Array[Autoload.stats]
# Called when the node enters the scene tree for the first time.
@export var lvl_rewards:Dictionary[int,Autoload.lvl_rewards]
