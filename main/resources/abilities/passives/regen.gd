extends base_passive



func round_end(char:base_character):
	#char.take_heal(1)
	if char.health<char.max_health:
		var amount =await Util.roll_hit_vis(0,6,1,char.global_position,2,damage_type)
		char.take_heal(Util.calc_dice_result(amount))
	#char.spawn_text_ind("regenerated 1",char.global_position)
	await super.round_end(char)
	return true
