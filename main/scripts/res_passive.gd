extends Node2D
class_name base_passive
@export_multiline() var details:String=""
@export var damage_type:Autoload.damage_types=0
#@export var name:String="Passive"


func set_up(char:base_character):
	return true
	pass
	
	
func turn_end(char:base_character):
	return true
	pass

func round_end(char:base_character):
	#print(name," round end passive")
	return true
