extends base_passive

func crit_hit(target:base_character,char:base_character):
	#char.action_used=false
	char.gain_exhc(1)
	print("exhaust should be gained from crit")
	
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
