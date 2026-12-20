extends base_dot

func turn_effect(target:base_character,adv:int=0):
	var targets:=Autoload.current_map.get_target_in_range(target.global_position,3,target.team)
	if targets.has(target):
		targets.erase(target)
	var targ:base_character=targets.pick_random()
	if is_instance_valid(targ) and targ.add_overtime_effect(self.duplicate()):
		targ.spawn_text_ind("infected",targ.global_position)
	if await super.turn_effect(target)==false:
		return false
	return true
