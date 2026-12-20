extends base_passive
@export_file("*.tscn") var dot:String
@export var range:int=2

func set_up(char:base_character):
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	#char.get
	var targets= Autoload.current_map.get_target_in_range(char.global_position,range,-1)
	for target in targets:
		if is_instance_valid(target) and target!=char:
			target.add_overtime_effect(load(dot).instantiate())
	await super.turn_end(char)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
