extends base_passive

func crit_hit(char:base_character):
	var damage=await Util.roll_hit_vis(0,20,1,char.global_position,2,damage_type)
	if is_instance_valid(char):
		char.take_damage(Util.calc_dice_result(damage),damage_type)
	return true
	#char.action_used=false
	
	
func set_up(char:base_character):
	await super.set_up(char)
	char.critikal_attacked.connect(crit_hit)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
