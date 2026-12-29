extends Node

var current_map:base_map
var ui_handler:base_ui_handler
var current_dungeon:res_dungeon
var current_adventure:res_adventure
var character_menu:ui_character_menu
var root_scene:Root
var menu:ui_menu
var warband: res_warband
var blockesc:bool=false

enum lvl_rewards {
	nothing=0,
	#atribute_point=1,
	skill_point=2,
	passive_point=3,
	subclass_point=4,
}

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
	stealth=5,
	res_regeneration=6,
	gain_movement=7,
	stun=8,
	summon=9
	#fire,
	#ice,
	#poison,
	#holy,
	#lifesteal,
	#armor,
	
}

enum damage_types {
	physical=0,
	fire=1,
	ice=2,
	poison=3,
	holy=4,
	dark=5,
	bleed=6,
	magic=7
}

func start_adventure():
	var adv:res_adventure=load("res://main/resources/dungeons/maps/adventure.tres").duplicate()
	Autoload.warband.lives=3
	#adv.placing=0
	Autoload.current_adventure=adv
	
	next_dungeon()
	pass

func next_dungeon():
	var dung:res_dungeon=Autoload.current_adventure.get_next_dungeon()
	Autoload.current_dungeon=dung
	Autoload.root_scene.start_dungeon(dung)
	pass

func save_party():
	if Autoload.warband!=null:
		ResourceSaver.save(Autoload.warband,"user://warband1.tres")
	if Autoload.current_adventure!=null:
		ResourceSaver.save(Autoload.current_adventure,"user://adventure1.tres")
	if Autoload.current_dungeon!=null:
		ResourceSaver.save(Autoload.current_dungeon,"user://dungeon1.tres")
	pass
func load_party():
	if ResourceLoader.exists("user://warband1.tres"):
		warband = load("user://warband1.tres")
		print(warband)
	if ResourceLoader.exists("user://adventure1.tres"):
		current_adventure=load("user://adventure1.tres")
	if ResourceLoader.exists("user://dungeon1.tres"):
		current_dungeon=load("user://dungeon1.tres")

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
