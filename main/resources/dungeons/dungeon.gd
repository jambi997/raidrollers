extends Resource
class_name res_dungeon

@export var rooms:Array[res_room]
@export var boss_rooms:Array[res_room]
@export var final_boss_room:res_room
@export var deepness:int=5
var player_pos=0
var boss_room_entered=false
var current_room:res_room

func start_dungeon():
	player_pos=0
	boss_room_entered=false
	#move_deeper()

func get_room()->res_room:
	if boss_room_entered==true:
		player_pos=0
		boss_room_entered=false
		#Autoload.current_dungeon=null
		#if Autoload.current_map!=null:
			#Autoload.current_map.queue_free()
		#Autoload.current_map=null
		#Autoload.menu.show()
		#return null
		
		
		#Autoload.menu._on_start_pressed()
		#return null
	#print(player_pos%3," dp",player_pos)
	if player_pos>=deepness:
		boss_room_entered=true
		return final_boss_room
	if player_pos%3==0:
		return boss_rooms.pick_random()
	return rooms.pick_random()
	pass

func move_deeper()->res_room:
	player_pos+=1
	print(player_pos)
	current_room=get_room()
	return current_room
