extends base_overtime_effect
class_name base_hot

func turn_effect(target:base_character,adv:int=0):
	if !super.turn_effect(target):
		return false
	var roll=await Util.roll_hit_vis(adv,sides,dices,target.global_position,2,damage_type)
	var res=Util.calc_dice_result(roll)
	if is_instance_valid(target):
		target.take_heal(res)
		#target.spawn_text_ind(str(res),target.global_position)
	#super.turn_effect(target)
	return true
	pass
