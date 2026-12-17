extends base_passive


#func blow(char:base_character):
	#if Util.dice(12)==12:
		#var targets:=Autoload.current_map.get_target_in_range(char.global_position,3,-1)
		#for target in targets:
			#var damage=await Util.roll_hit_vis(0,8,1,target.global_position,2,Autoload.damage_types.fire)
			#target.take_damage(Util.calc_dice_result(damage),damage_type)
	#return true

func gain_mana(amount:int,char:base_character):
	if char.resource<char.max_resource:
		char.spawn_text_ind(char.get_resource_type_str(),char.global_position)
	char.gain_resource(1)
	

func set_up(char:base_character):
	char.damage_taken.connect(gain_mana.bind(char))
	pass
	await super.set_up(char)
	return true

func round_end(char:base_character):
	await super.round_end(char)
	return true
