extends base_passive
class_name base_summon_passive
@export var companion:res_entity
@export var amount:int=1
@export var round_end_amount:int=0

func set_up(char:base_character):
	await super.set_up(char)
	for i in amount:
		Autoload.current_map.spawn_a_mob(companion,char.team)
	return true
	pass
	
	
func turn_end(char:base_character):
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	for i in round_end_amount:
		Autoload.current_map.spawn_a_mob(companion,char.team)
	await super.round_end(char)
	return true
