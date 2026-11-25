extends Control
class_name base_unit_data

@export var title:Label
@export var data:Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func show_data(trg:base_character):
	title.text=trg.character_sheet.name
	global_position=trg.global_position
	if global_position.x>=0:
		position.x+=40
	else:
		position.x-=40
	data.text="Health: "+str(trg.health)+"/"+str(trg.max_health)+"\n"
	data.text+= Autoload.ui_handler.get_res_name(trg.character_sheet.resource_type)+": "+str(trg.resource)+"/"+str(trg.max_resource)+"\n"
	data.text+="Armor: "+str(trg.armor)+"\nEvasion: "+str(trg.evasion)
	show()
	await trg.stats_changed
	show_data(trg)
	pass


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if visible:
		#global_position=get_global_mouse_position()
	pass
