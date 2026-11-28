extends Node

var current_map:base_map
var ui_handler:base_ui_handler
var current_dungeon:res_dungeon
var character_menu:ui_character_menu
var root_scene:Root
var menu:ui_menu
var warband: res_warband
var blockesc:bool=false
enum keywords {
	##target attack
	attack=0,
	##heals friendly
	healing=1,
	##can be used after a successfull attack as an extra
	quick=2,
	###turn ends after its used
	slow=3,
	teleport=4,
	#stealth=5,
	res_regeneration=6,
	gain_movement=7,
	stun=8
	#fire,
	#ice,
	#poison,
	#holy,
	#lifesteal,
	#armor,
	
}

enum stats {
	strength,
	dexterity,
	resilience,
	inteligence,
	wisdom,
	charisma
}

enum resource_types {
	energy=0,
	rage=1,
	mana=2,
}
