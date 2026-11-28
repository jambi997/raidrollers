extends Node2D
class_name base_overtime_effect
@export_range(1,10) var dices:int=1
@export_range(2,20) var sides:int=4
@export_range(2,20) var exit_dice_sides:int=4

func turn_effect(target:base_character):
	if Util.dice(exit_dice_sides)==1:
		queue_free()
	pass
