extends Control
class_name base_hit_indicator

@export var label:Label
@export var labelcont:PanelContainer
@export var timer:Timer
#@export var diceworld:Node3D
#@export var diceplace:Node3D
var d6path=preload("res://main/game/ui/dices/d6.tscn")
@export var diceroller:DiceRollerControl
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	diceroller.hide()
	pass # Replace with function body.

#func clean_dice

#func spawn_d6():
	#var d6:base_d6=d6path.instantiate().duplicate()
	#var spawnpos:float=3
	#d6.global_position.x+=randf_range(-spawnpos,spawnpos)
	#d6.global_position.z+=randf_range(-spawnpos,spawnpos)
	#diceplace.add_child(d6)
	#pass

func display_dicerolling(dices:Array[int],pos:Vector2,speed=1,dtype:Autoload.damage_types=0):
	#print(dices)
	labelcont.hide()
	global_position=pos
	#position.y-=30
	diceroller.show()
	diceroller.dice_set.clear()
	print(dices," dices")
	for dface in dices:
		var dice=DiceDef.new()
		print("D"+str(dface))
		dice.shape=DiceShape.new("D"+str(dface))
		if dtype==Autoload.damage_types.physical:
			dice.color=Color.LIGHT_GRAY
		if dtype==Autoload.damage_types.fire:
			dice.color=Color.CRIMSON
		if dtype==Autoload.damage_types.ice:
			dice.color=Color.SKY_BLUE
		if dtype==Autoload.damage_types.poison:
			dice.color=Color.PALE_GREEN
		if dtype==Autoload.damage_types.holy:
			dice.color=Color.GOLD
		if dtype==Autoload.damage_types.dark:
			dice.color=Color.MEDIUM_PURPLE
		if dtype==Autoload.damage_types.bleed:
			dice.color=Color.MEDIUM_VIOLET_RED
		diceroller.dice_set.append(dice)
	diceroller.set_up()
	if speed==1:
		diceroller.roll()
	else:
		diceroller.quick_roll()
	#diceroller.quick_roll()
	await diceroller.roll_finnished
	await Util.wait_until(0.2)
	#print(diceroller.per_dice_result())
	timer.start()
	#queue_free()
	return diceroller.per_dice_result()
	pass

func display_hit(hit_array:Array[int],pos:Vector2):
	global_position=pos+Vector2(randi_range(-10,10),0)#randi_range(1,-1))
	#rotation_degrees+=randi_range(-10,10)
	show()
	labelcont.show()
	diceroller.hide()
	label.text=""
	var val=0
	for hit in hit_array:
		#spawn_d6()
		#var dice=DiceDef.new()
		#dice.shape=DiceShape.new("D20")
		#diceroller.dice_set.append(dice)
		#label.text+=str(hit)+" "
		val+=hit
	#diceroller.roll()
	#await Util.wait_until(0.1)
	if len(hit_array)>1:
		#label.text+="= "+str(val)
		pass
	label.text+=str(val)
	await Util.wait_until(1)
	hide()
	queue_free()

func display_text(text:String,pos:Vector2):
	labelcont.show()
	global_position=pos+Vector2(randi_range(-10,10),0)#randi_range(1,-1))
	#rotation_degrees+=randi_range(-10,10)
	global_position=pos
	show()
	label.text=text
	await Util.wait_until(1)
	hide()
	queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.
