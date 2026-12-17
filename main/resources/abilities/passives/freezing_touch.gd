extends base_passive

func freeze(target:base_character,char:base_character):
	#char.action_used=false
	if Util.dice(12)==12:
		target.exhaust(1)
		target.take_damage(1,Autoload.damage_types.ice)
		target.spawn_text_ind("freezed",target.global_position)
	#print("exhaust should be gained from crit")
	
func set_up(char:base_character):
	await super.set_up(char)
	char.enemy_hitted.connect(freeze.bind(char))
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
