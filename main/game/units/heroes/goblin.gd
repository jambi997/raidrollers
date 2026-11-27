extends base_character

func activation_start():
	super.activation_start()
	return true
	
func turn_actions():
	await activation_start()
	await super.turn_actions()
	var map :=Autoload.current_map
	var ab :res_ability=get_available_abilities().pick_random()
	if ab==null:
		activation_ends()
		return true
	var targets:=Autoload.current_map.get_target_in_range(global_position,ab.range,1)
	if len(targets)>0:
		attack(targets.pick_random(),ab)
		activation_ends()
		return true
	#var rand_target:base_character=map.get_enemies().pick_random()
	var target=map.get_allies().pick_random()
	var path = map.calc_path_macro(global_position,target.global_position,self)
	await map.walk_path(path,self)
	targets=Autoload.current_map.get_target_in_range(global_position,1,1)
	if len(targets)>0:
		attack(targets.pick_random(),get_all_abilites().pick_random())
	map.movement_line.clear_points()
	activation_ends()
	#print("gbboss")
	return true
	pass
