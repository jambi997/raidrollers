extends Resource
class_name res_dungeon

@export var name:String
@export_range(1,70) var dungeon_level:int=1
@export var rooms:Array[res_room]
@export var boss_rooms:Array[res_room]
@export var final_boss_room:res_room
@export var deepness:int=3
@export var player_pos=1
var boss_room_entered=false
var current_room:res_room

func start_dungeon():
	print(name+" dungeon started")
	player_pos=0
	boss_room_entered=false
	#move_deeper()

func get_room()->res_room:
	print(player_pos," plpos ")
	if boss_room_entered==true:
		player_pos=0
		boss_room_entered=false
		#start_dungeon()
		Autoload.current_dungeon=null
		if Autoload.current_map!=null:
			Autoload.current_map.queue_free()
		Autoload.current_map=null
		Autoload.next_dungeon()
		#Autoload.menu.show()
		return null
		
		
		#Autoload.menu._on_start_pressed()
		#return null
	#print(player_pos%3," dp",player_pos)
	var return_room:res_room=rooms.pick_random().duplicate(true)
	if player_pos>=deepness and !boss_room_entered:
		boss_room_entered=true
		print("entered_boss_room")
		return_room= final_boss_room.duplicate(true)
		return_room.final_boss_room=true
		return return_room
	if player_pos%2==0: #Util.dice(3)==1: #player_pos%3==0:
		return_room= boss_rooms.pick_random().duplicate(true)
		return_room.boss_room=true
		return return_room
	return return_room#rooms.pick_random().duplicate(true)
	pass

func move_deeper()->res_room:
	#print(player_pos)
	player_pos+=1
	current_room=get_room()
	return current_room
