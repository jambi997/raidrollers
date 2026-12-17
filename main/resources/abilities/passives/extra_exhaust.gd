extends base_passive
@export var amount=1

func set_up(char:base_character):
	await super.set_up(char)
	#char.armor+=1
	char.max_exhaust_count+=amount
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
