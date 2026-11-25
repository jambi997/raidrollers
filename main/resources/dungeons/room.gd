extends Resource
class_name res_room

@export_file("*.tscn") var scene:String="res://main/game/example_map.tscn"
@export var enemies:Array[res_entity]
var loot
