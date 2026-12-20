extends base_passive

func reflect(target:base_character,char:base_character,):
	if Util.dice(6)>4:
		var damage=await Util.roll_hit_vis(0,8,1,target.global_position,2,0)
		if target!=null:
			target.take_damage(Util.calc_dice_result(damage),damage_type)
		Util.spawn_text_ind("reflected",char.global_position)
	return true

func set_up(char:base_character):
	char.got_hit_melee.connect(reflect.bind(char))
	pass
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass
