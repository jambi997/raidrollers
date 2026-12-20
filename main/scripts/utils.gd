extends Resource
class_name Util

static func roll_hit(advantage:int=0,dsides=6,dices=2)->Array[int]:
	var all_dices:Array[int]=[]
	var calc_dices:Array[int]=[]
	var advantagous=true
	if advantage<0:
		advantagous=false
		advantage*=-1
	for i in dices+advantage:
		var res = dice(dsides)
		all_dices.append(res)
	#if advantage==0:
		#return all_dices
	for i in dices:
		if advantagous:
			var tmax =all_dices.max()
			calc_dices.append(tmax)
			all_dices.erase(tmax)
		else:
			var tmin = all_dices.min()
			calc_dices.append(tmin)
			all_dices.erase(tmin)
	return calc_dices

static func spawn_text_ind(text:String, tpos:Vector2):
	var thi:base_hit_indicator=load("res://main/game/ui/hit_indicator.tscn").instantiate()
	Autoload.ui_handler.add_child(thi)
	await thi.display_text(text,tpos) 

static func roll_hit_vis(advantage:int=0,dsides=6,dices=2,tposition:Vector2=Vector2(0,0),rollspeed=1,dtype:Autoload.damage_types=0)->Array[int]:
	var advantagous=true
	if advantage<0:
		advantagous=false
		advantage*=-1
	var hind:base_hit_indicator=load("res://main/game/ui/hit_indicator.tscn").instantiate()
	if Autoload.current_map!=null:
		Autoload.ui_handler.add_child(hind)
		#Autoload.current_map.add_child(hind)
	var all_dices:Array[int]=[]
	var calc_dices:Array[int]=[]
	#for i in dices+advantage:
	var tdicearr:Array[int]=[]
	for i in advantage+dices:
		tdicearr.append(dsides)
	var tresult = await hind.display_dicerolling(tdicearr,tposition,rollspeed,dtype)
	if tresult==null:
		return [0]
	for res in tresult:
		print("res ",tresult[res])
		all_dices.append(tresult[res])
	for i in dices:
		if advantagous:
			var tmax =all_dices.max()
			calc_dices.append(tmax)
			all_dices.erase(tmax)
		else:
			var tmin = all_dices.min()
			calc_dices.append(tmin)
			all_dices.erase(tmin)
	#hind.queue_free()
	#print(tresult)
	
	#spawn_text_ind(str(calc_dice_result(calc_dices)),tposition)
	return calc_dices
	pass
	pass

static func is_crit(dices:Array[int],target=6)->bool:
	var critted=true
	for tdice in dices:
		if tdice<target:
			critted=false
	return critted

static func calc_dice_result(dices:Array[int])->int:
	var result=0
	for tdice in dices:
		result+=tdice
	return result

static func wait_until(sec:float=1):
	var timer=Timer.new()
	timer.wait_time=sec
	#if Autoload.root_scene:
		#Autoload.root_scene.add_child(timer)
	#else:
	Autoload.add_child(timer)
	timer.start()
	await timer.timeout
	timer.queue_free()
	return true

static func dice(sides=6,smallest=1):
	return randi_range(smallest,sides)


static func create_dice(sides=6,damage_type:Autoload.damage_types=0)->DiceDef:
	var tdice=DiceDef.new()
	print("D"+str(sides))
	tdice.shape=DiceShape.new("D"+str(sides))
	var dtype=damage_type
	if dtype==Autoload.damage_types.physical:
		tdice.color=Color.LIGHT_GRAY
	if dtype==Autoload.damage_types.fire:
		tdice.color=Color.CRIMSON
	if dtype==Autoload.damage_types.ice:
		tdice.color=Color.LIGHT_SKY_BLUE #SKY_BLUE
	if dtype==Autoload.damage_types.poison:
		tdice.color=Color.PALE_GREEN
	if dtype==Autoload.damage_types.holy:
		tdice.color=Color.GOLD
	if dtype==Autoload.damage_types.dark:
		tdice.color=Color.MEDIUM_PURPLE
	if dtype==Autoload.damage_types.bleed:
		tdice.color=Color.MEDIUM_VIOLET_RED
	if dtype==Autoload.damage_types.magic:
		tdice.color=Color.ROYAL_BLUE
	return tdice
