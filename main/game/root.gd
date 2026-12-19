extends Node2D
class_name Root
@export var game_layer:Node2D
@export var sviewportcontainer:SubViewportContainer
@export var sviewport:SubViewport
@onready var abbutton=preload("res://main/game/ui/abilty_button.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#OS.shell_open(OS.get_user_data_dir())
	Autoload.root_scene=self
	Autoload.load_party()
	await Util.wait_until(0.1)
	Autoload.menu.show()
	#start_dungeon(load("res://main/resources/dungeons/goblin_cave.tres"))
	#print(int(1.8))
	pass # Replace with function body.


func start_dungeon(dung:res_dungeon):
	if Autoload.current_map!=null:
		Autoload.current_map.queue_free()
	Autoload.current_dungeon=dung
	dung.start_dungeon()
	go_next_room()


func go_next_room():
	if Autoload.current_map!=null:
		Autoload.current_map.queue_free()
	if Autoload.current_dungeon==null:
		return
	var room:res_room =Autoload.current_dungeon.move_deeper()
	if room==null:
		return
	var troomi:base_map=load(room.scene).instantiate()
	troomi.room_data=room
	troomi.room_enemies=room.enemies
	game_layer.add_child(troomi)
	Autoload.ui_handler.start_new_round()
	pass
func reload_room():
	var trm := Autoload.current_map.room_data
	
	#var troomi=Autoload.current_map.duplicate()
	Autoload.current_map.queue_free()
	load_room(trm)
	#game_layer.add_child(troomi)
	#Autoload.ui_handler.start_new_round()

func load_room(room:res_room):
	#var room:res_room =Autoload.current_dungeon.move_deeper()
	if room==null:
		return
	var troomi:base_map=load(room.scene).instantiate()
	troomi.room_data=room
	troomi.room_enemies=room.enemies
	game_layer.add_child(troomi)
	Autoload.ui_handler.start_new_round()

func _on_tree_exiting() -> void:
	Autoload.save_party()
	pass # Replace with function body.
