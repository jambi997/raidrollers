extends base_passive

func reflect(char:base_character,target:base_character):
	if Util.dice(6)==6:
		var damage=await Util.roll_hit_vis(0,6,1,target.global_position,2,0)
		target.take_damage(Util.calc_dice_result(damage),damage_type)
	return true

func set_up(char:base_character):
	char.got_hit_melee.connect(reflect)
	pass
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass
