extends base_passive


func blow(amount:int,char:base_character):
	if Util.dice(8)==8:
		var targets:=Autoload.current_map.get_target_in_range(char.global_position,2,-1)
		for target in targets:
			var damage=await Util.roll_hit_vis(0,8,1,target.global_position,2,Autoload.damage_types.fire)
			if target!=null:
				target.take_damage(Util.calc_dice_result(damage),damage_type)
		print("explosive skin triggered")
	return true

func set_up(char:base_character):
	char.damage_taken.connect(blow.bind(char))
	pass
	await super.set_up(char)
	return true

func round_end(char:base_character):
	await super.round_end(char)
	return true
