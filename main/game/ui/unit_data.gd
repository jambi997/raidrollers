extends Control
class_name base_unit_data

@export var title:Label
@export var data:Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func show_data(trg:base_character):
	title.text=trg.character_sheet.name
	var screen_pos=trg.get_global_transform_with_canvas().origin
	screen_pos=screen_pos/Vector2( Autoload.root_scene.sviewport.size)*Autoload.root_scene.sviewportcontainer.size
	#var screen_pos= trg.global_position #trg.get_global_transform_with_canvas().origin
	screen_pos+=Autoload.root_scene.sviewportcontainer.global_position
	global_position=screen_pos#trg.global_position
	var diff=110
	if trg.global_position.x>=0:
		position.x+=diff
	else:
		position.x-=diff
	position.y-=trg.global_position.y/2
	data.text="LvL: "+str(trg.character_sheet.lvl)+"\n"
	data.text+="Health: "+str(trg.health)+"/"+str(trg.max_health)+"\n"
	data.text+= Autoload.ui_handler.get_res_name(trg.character_sheet.resource_type)+": "+str(trg.resource)+"/"+str(trg.max_resource)+"\n"
	data.text+="Evasion: "+str(trg.evasion)+"\n"
	for res in trg.armor.keys():
		data.text+=str(Autoload.damage_types.keys()[res])+" resistance: "+str(trg.armor[res])+"\n"
	show()
	await trg.stats_changed
	show_data(trg)
	pass


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if visible:
		#global_position=get_global_mouse_position()
	pass
