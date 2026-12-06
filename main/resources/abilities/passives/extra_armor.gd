extends base_passive


func set_up(char:base_character):
	await super.set_up(char)
	#char.armor+=1
	for key in char.armor.keys():
		char.armor[key]+=1
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
