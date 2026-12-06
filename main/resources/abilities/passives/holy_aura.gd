extends base_passive


func set_up(char:base_character):
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	var targets:= Autoload.current_map.get_target_in_range(char.global_position,2,char.team)
	for target in targets:
		if is_instance_valid(target) and target.health<target.max_health:
			var amount =await Util.roll_hit_vis(0,6,1,target.global_position,2,damage_type)
			#pass
			target.take_heal(Util.calc_dice_result(amount))
		#target.add_overtime_effect(load(dot).instantiate())
	await super.turn_end(char)
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
