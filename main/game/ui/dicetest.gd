extends Node

@export var dice_roller_control: DiceRollerControl

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#set_up_dice.call_deferred()
	set_up_dice()
	#await Util.wait_until(5)
	#dice_roller_control.show_faces([2,2,2,])
	#dice_roller_control.
	#dice_roller_control.roll()
	pass # Replace with function body.

func set_up_dice():
	var olcontr=dice_roller_control.duplicate(true)
	#dice_roller_control.queue_free()
	#dice_roller_control.hide()
	#dice_roller_control=DiceRollerControl.new()
	dice_roller_control.position=olcontr.position
	dice_roller_control.dice_set.clear()
	for dface in [4,12,20,6,8,12,10,"10x10"]:
		var dice=DiceDef.new()
		print("D"+str(dface))
		dice.shape=DiceShape.new("D"+str(dface))
		dice.color=Color.AQUA
		dice_roller_control.dice_set.append(dice)
		#dice_roller_control.dice_set.
	print(dice_roller_control.dice_set.size()," size")
	#add_child(dice_roller_control)
	dice_roller_control.set_up()
	#await Util.wait_until(1)
	dice_roller_control.roll()
	print("helo")
	await dice_roller_control.roll_finnished
	print(dice_roller_control.per_dice_result()," size")
	print(dice_roller_control.dice_set.size())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
