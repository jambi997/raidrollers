extends base_passive


func set_up(char:base_character):
	await super.set_up(char)
	char.armor[Autoload.damage_types.fire]-=10
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	if char.health>char.max_health*-1 and char.alive==false:
		char.take_heal(char.max_health*2)
		char.spawn_text_ind("reanimated",char.global_position)
	await super.round_end(char)
	return true
