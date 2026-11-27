extends Resource
class_name res_class
@export var name:String
@export var resource_type:Autoload.resource_types
@export var available_subclasses:Array[res_subclass]
@export var ability_pool:Array[res_ability]
@export var starting_equipment:Array[res_item]
#@export var class_textures:Array[Texture]
@export var primary_stats:Array[Autoload.stats]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
