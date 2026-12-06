extends base_passive

func set_up(char:base_character):
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	var targets = Autoload.current_map.get_target_in_range(char.global_position,50,char.get_enemy_team())
	#targets.erase(char)
	var target=targets.pick_random()
	if target!=null:
		var damage=await Util.roll_hit_vis(0,20,1,target.global_position,2,damage_type)
		target.take_damage(Util.calc_dice_result(damage),damage_type)
	return true
