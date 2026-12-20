extends base_passive

func gain_resource(target:base_character,char:base_character):
	char.gain_resource(1)
	#char.spawn_text_ind("1 ")

func set_up(char:base_character):
	await super.set_up(char)
	char.attack_missed.connect(gain_resource.bind(char))
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
