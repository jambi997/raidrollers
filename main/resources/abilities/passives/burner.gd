extends base_passive

func burner(target:base_character,char:base_character):
	#char.action_used=false
	if target.takes_damage_type_ot(damage_type):
		var d= await Util.roll_hit_vis(0,8,1,target.global_position,1,damage_type)
		target.take_damage(Util.calc_dice_result(d),damage_type)
		#target.spawn_text_ind("burnerd",target.global_position)
	#print("exhaust should be gained from crit")
	
func set_up(char:base_character):
	await super.set_up(char)
	char.enemy_hitted.connect(burner.bind(char))
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
