extends Resource
class_name res_dungeon

@export var rooms:Array[res_room]
@export var boss_rooms:Array[res_room]
@export var final_boss_room:res_room
@export var deepness:int=3
var player_pos=0
var boss_room_entered=false
var current_room:res_room

func start_dungeon():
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
	if player_pos>=deepness and !boss_room_entered:
		boss_room_entered=true
		print("entered_boss_room")
		return final_boss_room.duplicate(true)
	if Util.dice(3)==1: #player_pos%3==0:
		return boss_rooms.pick_random().duplicate(true)
	return rooms.pick_random().duplicate(true)
	pass

func move_deeper()->res_room:
	#print(player_pos)
	player_pos+=1
	current_room=get_room()
	return current_room
