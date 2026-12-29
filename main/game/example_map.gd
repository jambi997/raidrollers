extends Node2D
class_name base_map

@export var tilemap:TileMapLayer
@export var tilemarkers:TileMapLayer
@export var camera_2d: Camera2D 
@export var room_data:res_room
@export var raiding_party:Array[res_entity]
@export var room_enemies:Array[res_entity]
var calc_state=rest
@export var movement_line:Line2D
@export var unit_pool:Node2D
var current_path:Array[Vector2]=[]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#camera_2d.zoom=Vector2(1.6667,1.6667)
	raiding_party=Autoload.warband.units
	Autoload.current_map=self
	randomize_map()
	#place_markers()
	spawn_allies()
	spawn_enemies()
	pass # Replace with function body.

func randomize_map():
	place_markers()
	var obstacles_atl=[Vector2(0,1)]
	var cells= tilemarkers.get_used_cells()
	#for cell in cells:
		#if tilemap.ce
	for i in randi_range(2,6):
		var cell = cells.pick_random()
		tilemap.set_cell(cell,0,obstacles_atl.pick_random())
		cells.erase(cell)
		pass
	place_markers()

func rest(delta=0):
	pass

func spawn_allies():
	for ally in raiding_party:
		spawn_a_mob(ally,1)
	pass

func spawn_enemies():
	for enemy in room_enemies:
		var en:=spawn_a_mob(enemy,2)
		en.canvas_group.scale.x*=-1
	pass

func get_target_in_range(center: Vector2, range: int, team = -1) -> Array[base_character]:
	var ttargets: Array[base_character] = []
	var center_cell = tilemarkers.local_to_map(tilemarkers.to_local(center))
	var tunits = unit_pool.get_children()
	for unit: base_character in tunits:
		var unit_cell = tilemarkers.local_to_map(tilemarkers.to_local(unit.global_position))
		var distance = absi(unit_cell.x - center_cell.x) + absi(unit_cell.y - center_cell.y)

		if distance > range:
			continue

		if team >= 0 and unit.team != team:
			continue

		ttargets.append(unit)

	return ttargets

func get_free_tile(side: String) -> Vector2i:
	var cells = tilemarkers.get_used_cells()
	cells = cells.filter(func(cell): return !tilemarkers.get_cell_tile_data(cell).get_custom_data("occupied"))

	if cells.is_empty():
		return Vector2i(-1, -1)

	var extreme_x = cells.map(func(cell): return cell.x).min() if side == "left" else cells.map(func(cell): return cell.x).max()
	var column = cells.filter(func(cell): return cell.x == extreme_x)

	return column.pick_random()

func spawn_a_mob(tent:res_entity,team:int)->base_character:
	tent=tent.duplicate()
	var body:base_character = load(tent.body).instantiate()
	body.team=team
	var cell
	tent.gain_race_body()
	if team==1:
		cell = get_free_tile("left")
	else:
		cell = get_free_tile("right")
		tent.resistances=tent.resistances.duplicate()
		tent.spill_stats()
		tent.lvl=Autoload.current_dungeon.dungeon_level
		var ally:res_entity=Autoload.warband.units.pick_random()
		if tent.lvl<ally.lvl:
			tent.lvl+=(ally.lvl-tent.lvl)
			if room_data.boss_room:
				tent.lvl+=2
			if room_data.final_boss_room:
				tent.lvl+=3
			#if Autoload.current_map
		#if tent.
	tilemarkers.set_cell(cell,0,Vector2i(1,0))
	body.global_position= to_global(tilemarkers.map_to_local(cell))
	#body.global_position.y+=5
	body.set_up_char(tent,true)
	unit_pool.add_child(body)
	return body
	pass

func place_markers():
	tilemarkers.clear()
	for cell in tilemap.get_used_cells():
		#print(tilemap.get_cell_tile_data(cell).get_custom_data("ground"))
		if tilemap.get_cell_tile_data(cell).get_custom_data("ground")==true:
			tilemarkers.set_cell(cell,0,Vector2i(0,0))
	pass

func get_allies()->Array[base_character]:
	var allies:Array[base_character]=[]
	for tent:base_character in unit_pool.get_children():
		if tent.team==1:
			allies.append(tent)
	return allies

func check_for_clear_room()->bool:
	for enemy in get_enemies():
		if enemy.alive:
			return false
	return true

func check_for_player_lost()->bool:
	for ally in get_allies():
		if ally.alive:
			return false
	return true

func get_enemies()->Array[base_character]:
	var enemies:Array[base_character]=[]
	for tent:base_character in unit_pool.get_children():
		if tent.team!=1:
			enemies.append(tent)
	return enemies

func find_character(pos:Vector2)->base_character:
	for char:base_character in get_characters():
		if char.global_position==pos:
			return char
	return null

func get_characters():#->Array[base_character]:
	return unit_pool.get_children()

func get_available_enemies()->Array[base_character]:
	var enemies:Array[base_character]=[]
	for en in get_enemies():
		if en.exhaust_count>0 and en.alive:
			enemies.append(en)
	return enemies

#ISSUE for some reason units cant move after getting back their turn
func round_ends():
	for unit:base_character in unit_pool.get_children():
		if unit!=null and is_instance_valid(unit):
			await unit.round_ends()
	await Util.wait_until(0.1)
	for unit:base_character in unit_pool.get_children():
		unit.check_to_remove()
	return true
	pass

func check_for_available_friends():
	for unit in get_allies():
		if unit.exhaust_count>0 and unit.alive:
			return true
	return false

func check_for_available_fiends():
	for unit in get_enemies():
		if unit.exhaust_count>0 and unit.alive:
			return true
	return false

#func activate_next():
	#pass

func clear_markers():
	Autoload.ui_handler.current_ability=null
	for char:base_character in unit_pool.get_children():
		char.lose_mark()

func player_turn():
	clear_markers()
	#movement_calc_start()
	pass

func enemy_turn():
	clear_markers()
	move_calc_ends()
	if len(get_available_enemies())==0:
		#Autoload.ui_handler.player_turn()
		return false
	await Util.wait_until(0.1)
	var rand_enemy:base_character=get_available_enemies().pick_random()
	await rand_enemy.turn_actions()
	activation_ended()
	#var rand_target:base_character=get_allies().pick_random()
	#var path = calc_path_macro(rand_enemy.global_position,rand_target.global_position,rand_enemy)
	#await walk_path(path,rand_enemy)
	#movement_line.clear_points()
	return true
	pass

func activation_ended():
	current_path=[]
	movement_line.clear_points()
	remove_markers()

func remove_markers():
	for unit:base_character in unit_pool.get_children():
		#unit.marked=false
		unit.lose_mark()
	

func movement_calc_start():
	calc_state=move_calc
	movement_line.clear_points()
	var ch=Autoload.ui_handler.current_char
	movement_line.add_point(movement_line.to_local(ch.global_position))
	movement_line.add_point(movement_line.to_local(ch.global_position))
	pass

func move_calc_ends():
	calc_state=rest

func get_tile_path(start: Vector2, target: Vector2) -> Array[Vector2]:
	var start_cell = tilemarkers.local_to_map(tilemarkers.to_local(start))
	var target_cell = tilemarkers.local_to_map(tilemarkers.to_local(target))

	var queue = [start_cell]
	var visited = {start_cell: null}

	var directions = [
		Vector2i.UP,
		Vector2i.DOWN,
		Vector2i.LEFT,
		Vector2i.RIGHT
	]

	while !queue.is_empty():
		var current = queue.pop_front()

		if current == target_cell:
			var path: Array[Vector2] = []
			var cell = target_cell

			while cell != null:
				if cell != target_cell or !tilemarkers.get_cell_tile_data(target_cell).get_custom_data("occupied"):
					path.push_front(tilemarkers.to_global(tilemarkers.map_to_local(cell)))

				cell = visited[cell]

			return path

		for dir in directions:
			var neighbor = current + dir

			if neighbor in visited:
				continue

			var tile_data = tilemarkers.get_cell_tile_data(neighbor)

			if tile_data == null:
				continue

			if tile_data.get_custom_data("occupied") and neighbor != target_cell:
				continue

			visited[neighbor] = current
			queue.append(neighbor)

	return []
func calc_path_macro(start:Vector2,target:Vector2,walker:base_character=Autoload.ui_handler.current_char):
	var tp := get_tile_path(start,target)
	#var walker:base_character=Autoload.ui_handler.current_char
	if len(tp)-1>walker.movement:
		#printerr("helo",len(tp),walker.movement)
		movement_line.modulate=Color.RED
		#current_path=[]
		current_path=tp
	else:
		current_path=tp
		movement_line.modulate=Color.BLUE
	movement_line.clear_points()
	for t in tp:
		movement_line.add_point(t)
	return tp
		
func walk_path(tpath:Array[Vector2]=current_path,walker:base_character=Autoload.ui_handler.current_char):
	if len(tpath)<=1:
		return false
	walker.moving=true
	var cell = tilemarkers.local_to_map(tilemarkers.to_local(tpath[0]))
	tilemarkers.set_cell(cell,0,Vector2i(0,0))
	tpath.remove_at(0)
	for tp in tpath:
		if walker.movement<=0:
			cell=tilemarkers.local_to_map(tilemarkers.to_local(walker.global_position))
			tilemarkers.set_cell(cell,0,Vector2i(1,0))
			walker.moving=false
			return false
		if walker.global_position.x>tp.x:
			walker.canvas_group.scale.x=-1
		elif walker.global_position.x<tp.x:
			walker.canvas_group.scale.x=1
		walker.global_position=tp
		walker.movement-=1
		await Util.wait_until(0.15)
	cell=tilemarkers.local_to_map(tilemarkers.to_local(tpath[len(tpath)-1]))
	tilemarkers.set_cell(cell,0,Vector2i(1,0))
	walker.moving=false
	movement_line.clear_points()
	#print(tpath,walker.movement)
	return true

func get_selected_mark_tile(gp:Vector2):
	var cell =tilemarkers.local_to_map(tilemarkers.to_local(gp))
	return cell

func check_selected_tile(gp: Vector2) -> bool:
	var cell = tilemarkers.local_to_map(tilemarkers.to_local(gp))
	var tile_data = tilemarkers.get_cell_tile_data(cell)

	if tile_data == null:
		return false

	return !tile_data.get_custom_data("occupied")

func move_calc(delta=0):
	if Autoload.ui_handler.current_char!=null and (Autoload.ui_handler.current_char.movement<=0 or Autoload.ui_handler.current_char.moving):
		return
	#var currcharr:=Autoload.ui_handler.current_char
	#movement_line.set_point_position(1,movement_line.get_local_mouse_position())
	if Input.is_action_just_pressed("select") and check_selected_tile(get_global_mouse_position()) and Autoload.ui_handler.current_char!=null:
		#if current_path!=[] and get_tile_path(Autoload.ui_handler.current_char.global_position,get_global_mouse_position())==current_path:
			#await walk_path()
			#Autoload.ui_handler.select_target(currcharr)
		calc_path_macro(Autoload.ui_handler.current_char.global_position,get_global_mouse_position())
			#movement_line.clear_points()
		#if mouse
	#Autoload.ui_handler.select_target(currcharr)
	#movement_line.points[1]=movement_line.get_local_mouse_position()

#func _process(delta: float) -> void:
func _input(event: InputEvent) -> void:
	calc_state.call()
