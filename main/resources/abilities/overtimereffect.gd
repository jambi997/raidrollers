extends Node2D
class_name base_overtime_effect
@export_range(1,10) var dices:int=1
@export_range(4,20) var sides:int=4
@export_range(4,20) var exit_dice_sides:int=4
@export var damage_type:Autoload.damage_types=0
func turn_effect(target:base_character):
	if Util.dice(exit_dice_sides)==1 and is_instance_valid(target):
		queue_free()
	return true
	pass
