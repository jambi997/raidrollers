extends Resource
class_name res_adventure

@export var name:String="Adventure"
@export var placing=0
@export var dungeons:Array[res_dungeon]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func get_next_dungeon()->res_dungeon:
	if placing>=len(dungeons):
		return dungeons.pick_random()
	var dung=dungeons[placing]
	Autoload.warband.lives+=1
	placing+=1
	return dung

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
