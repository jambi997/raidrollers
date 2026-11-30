extends RigidBody3D
class_name base_d6

@onready var grot=Vector3(randf_range(-5,5),randf_range(-5,5),randf_range(-5,5))
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grot=Vector3(randf_range(-5,5),randf_range(-5,5),randf_range(-5,5))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation_degrees.x+=grot.x
	rotation_degrees.y+=grot.y
	rotation_degrees.z+=grot.z

	pass
