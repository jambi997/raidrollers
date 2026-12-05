extends base_passive



func turn_end(char:base_character):
	char.take_heal(1)
	await super.turn_end(char)
	return true
