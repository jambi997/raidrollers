extends base_overtime_effect
class_name base_dot

func turn_effect(target:base_character,adv:int=0):
	var roll=await Util.roll_hit_vis(adv,sides,dices,target.global_position,2,damage_type)
	var res=Util.calc_dice_result(roll)
	if is_instance_valid(target):
		res-= clamp(target.armor[damage_type],1,9999)
		target.take_damage(res,damage_type)
		#target.spawn_text_ind(str(res),target.global_position)
	if !super.turn_effect(target):
		return false
	return true
	pass
