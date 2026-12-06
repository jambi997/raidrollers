extends base_passive



func turn_end(char:base_character):
	char.take_heal(1)
	char.spawn_text_ind("regenerated 1",char.global_position)
	await super.turn_end(char)
	return true
