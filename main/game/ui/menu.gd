extends Control
class_name ui_menu

@export var start_button:Button
@export var continue_button:Button
@export var show_party:Button
@export var how_to_play:PanelContainer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	Autoload.menu=self

func _on_start_pressed() -> void:
	hide()
	Autoload.start_adventure()
	#Autoload.warband=res_warband.new()
	#Autoload.character_menu.show()
	#Autoload.character_menu.create_party()
	#var dung =load("res://main/resources/dungeons/goblin_cave.tres").duplicate()
	#Autoload.root_scene.start_dungeon(dung)
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("escape"):
		if how_to_play.visible:
			how_to_play.hide()
			return
		if Autoload.blockesc:
			return
		if !visible:
			#if Autoload.character_menu.
			if Autoload.current_map!=null and Autoload.character_menu.visible:
				Autoload.character_menu.hide()
				return
			Autoload.character_menu.hide()
			show()
		else:
			if Autoload.current_map!=null and Autoload.current_dungeon!=null:
				hide()


func _on_party_pressed() -> void:
	Autoload.warband=res_warband.new()
	Autoload.character_menu.show()
	Autoload.character_menu.create_party()
	Autoload.current_adventure=null
	if Autoload.current_map!=null:
		Autoload.current_map.queue_free()
		Autoload.current_map=null
	Autoload.current_dungeon=null
	hide()
	pass # Replace with function body.

func save():
	pass

func _on_exit_pressed() -> void:
	Autoload.save_party()
	get_tree().quit()
	pass # Replace with function body.


func _on_visibility_changed() -> void:
	continue_button.disabled=true
	how_to_play.hide()
	if Autoload.warband==null:
		start_button.disabled=true
		show_party.disabled=true
	else:
		start_button.disabled=false
		show_party.disabled=false
		if Autoload.current_adventure!=null:
			continue_button.disabled=false
		
	pass # Replace with function body.


func _on_continue_pressed() -> void:
	if Autoload.current_map!=null:
		hide()
		return
	if Autoload.current_dungeon==null:
		Autoload.next_dungeon()
		hide()
		return
	Autoload.current_dungeon.player_pos-=1
	Autoload.root_scene.go_next_room()
	hide()
	pass # Replace with function body.


func _on_eparty_pressed() -> void:
	hide()
	Autoload.character_menu.show()
	pass # Replace with function body.


func _on_button_pressed() -> void:
	how_to_play.show()
	pass # Replace with function body.


func _on_closehtp_pressed() -> void:
	how_to_play.hide()
	pass # Replace with function body.
