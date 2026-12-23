extends base_character

func activation_start():
	super.activation_start()
	return true
	
func _ready() -> void:
	super._ready()
	sprite.modulate.r+=randf_range(-0.01,0.01)
	
func smart_ability_use(ab:res_ability):
	if ab==null:
		return false
	if ab.keywords.has(Autoload.keywords.attack):
		var targets:=Autoload.current_map.get_target_in_range(global_position,ab.range,1)
		if len(targets)<=0:
			return false
		await attack(targets.pick_random(),ab)
		return true
	else:
		var targets:=Autoload.current_map.get_target_in_range(global_position,ab.range,2)
		if len(targets)<=0:
			return false
		await use_action(targets.pick_random(),ab)
		return true
		
func turn_actions():
	await activation_start()
	await super.turn_actions()
	var map :=Autoload.current_map
	var ab :res_ability=get_available_abilities().pick_random()
	if ab==null:
		activation_ends()
		return true
	if await smart_ability_use(ab):
		await Util.wait_until(0.1)
		if len(get_available_abilities())>0:
			ab =get_available_abilities().pick_random()
			await smart_ability_use(ab)
			activation_ends()
			return true
	#var targets:=Autoload.current_map.get_target_in_range(global_position,ab.range,1)
	#if len(targets)>0:
		#attack(targets.pick_random(),ab)
		#var ab2 :res_ability=get_available_abilities().pick_random()
		#if ab2!=null:
			#attack(targets.pick_random(),ab2)
		#activation_ends()
		#return true
	#var rand_target:base_character=map.get_enemies().pick_random()
	var target=map.get_allies().pick_random()
	var path:Array[Vector2] = map.calc_path_macro(global_position,target.global_position,self)
	await map.walk_path(path,self)
	ab =get_available_abilities().pick_random()
	await smart_ability_use(ab)
	ab =get_available_abilities().pick_random()
	await smart_ability_use(ab)
	#if movement>0: #and !Autoload.current_map.get_target_in_range(global_position,ab.range,1):
		#target=map.get_allies().pick_random()
		#path = map.calc_path_macro(global_position,target.global_position,self)
		#await map.walk_path(path,self)
	#targets=Autoload.current_map.get_target_in_range(global_position,1,1)
	#if len(targets)>0:
		#attack(targets.pick_random(),get_available_abilities().pick_random())
	map.movement_line.clear_points()
	activation_ends()
	#print("gbboss")
	return true
	pass
