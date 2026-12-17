extends Resource
class_name res_room

@export_file("*.tscn") var scene:String="res://main/game/example_map.tscn"
@export var enemies:Array[res_entity]
@export var loot:Array[res_item]
@export var loot_amount=0
@export var xp:int=1
@export var boss_room=false
@export var final_boss_room=false
func get_reward_xp():
	var txp=0
	for en in enemies:
		txp+=en.lvl
	#var reward_xp
	return txp
	
func get_reward_loot():
	var rew:Array[res_item]=[]
	for i in loot_amount:
		rew.append(loot.pick_random())
	return rew
