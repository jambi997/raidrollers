extends base_overtime_effect
class_name base_dot

func turn_effect(target:base_character,adv:int=0):
	var roll=Util.roll_hit(adv+-1,sides,dices)
	var res=Util.calc_dice_result(roll)
	target.take_damage(res)
	target.spawn_hit_ind(roll,target.global_position)
	super.turn_effect(target)
	pass
