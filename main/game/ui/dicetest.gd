extends Node2D

@export var dice_roller_control: DiceRollerControl

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dice_roller_control.roll()
	await dice_roller_control.roll_finnished
	#dice_roller_control.show_faces([2,2,2,])
	#dice_roller_control.
	#dice_roller_control.roll()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
