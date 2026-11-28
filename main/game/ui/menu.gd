extends Control
class_name ui_menu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Autoload.menu=self

func _on_start_pressed() -> void:
	hide()
	Autoload.warband=res_warband.new()
	Autoload.character_menu.show()
	Autoload.character_menu.create_party()
	#var dung =load("res://main/resources/dungeons/goblin_cave.tres").duplicate()
	#Autoload.root_scene.start_dungeon(dung)
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("escape"):
		if Autoload.blockesc:
			return
		if !visible:
			#if Autoload.character_menu.
			if Autoload.current_dungeon!=null and Autoload.character_menu.visible:
				Autoload.character_menu.hide()
				return
			Autoload.character_menu.hide()
			show()
		else:
			if Autoload.current_map!=null and Autoload.current_dungeon!=null:
				hide()
