extends base_passive
@export_file("*.tscn") var dot:String
@export var range:int=2

func set_up(char:base_character):
	await super.set_up(char)
	return true
	pass
	
	
func turn_end(char:base_character):
	#char.get
	await super.turn_end(char)
	var targets= Autoload.current_map.get_target_in_range(char.global_position,range,char.get_enemy_team())
	for target in targets:
		var damage=await Util.roll_hit_vis(0,8,1,target.global_position,1,damage_type)
		if target!=null:
			target.take_damage(Util.calc_dice_result(damage),damage_type)
	return true
	pass

func round_end(char:base_character):
	await super.round_end(char)
	return true
