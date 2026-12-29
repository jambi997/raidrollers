extends base_passive


func set_up(char:base_character):
	char.armor[Autoload.damage_types.poison]+=20
	char.armor[Autoload.damage_types.bleed]+=20
	char.armor[Autoload.damage_types.physical]+=5
	char.dies.connect(char.remove_self)
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
