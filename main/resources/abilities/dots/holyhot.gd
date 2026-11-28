extends base_overtime_effect
class_name base_hot

func turn_effect(target:base_character,adv:int=0):
	var roll=Util.roll_hit(adv,sides,dices)
	var res=Util.calc_dice_result(roll)
	target.take_heal(res)
	target.spawn_hit_ind(roll,target.global_position)
	super.turn_effect(target)
	pass
