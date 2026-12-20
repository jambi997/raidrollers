extends Node2D
class_name base_overtime_effect
@export_range(1,10) var dices:int=1
@export_range(4,20) var sides:int=6
@export_range(4,20) var exit_dice_sides:int=6
@export var damage_type:Autoload.damage_types=0
@export var icon:Texture
func turn_effect(target:base_character):
	if Util.dice(exit_dice_sides)<4 and is_instance_valid(target):
		target.spawn_text_ind(str(name)+" exited",target.global_position)
		queue_free()
		return false
	return true
	pass
