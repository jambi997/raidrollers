extends base_passive



func set_up(char:base_character):
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	char.armor[Autoload.damage_types.physical]+=1
	await super.round_end(char)
	return true
