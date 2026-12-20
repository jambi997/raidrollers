extends base_passive


func set_up(char:base_character):
	char.dual_wielder=true
	await super.set_up(char)
	return true
	pass
	
	
