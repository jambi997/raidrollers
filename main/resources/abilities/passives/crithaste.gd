extends base_passive

func crit_hit(char:base_character):
	char.action_used=false
func set_up(char:base_character):
	await super.set_up(char)
	char.critikal_attacked.connect(crit_hit.bind(char))
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
