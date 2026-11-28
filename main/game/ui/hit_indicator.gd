extends Control
class_name base_hit_indicator

@export var label:Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func display_hit(hit_array:Array[int],pos:Vector2):
	global_position=pos+Vector2(randi_range(-10,10),0)#randi_range(1,-1))
	#rotation_degrees+=randi_range(-10,10)
	show()
	label.text=""
	var val=0
	for hit in hit_array:
		label.text+=str(hit)+" "
		val+=hit
	if len(hit_array)>1:
		label.text+="= "+str(val)
	await Util.wait_until(2)
	hide()
	queue_free()

func display_text(text:String,pos:Vector2):
	global_position=pos+Vector2(randi_range(-10,10),0)#randi_range(1,-1))
	#rotation_degrees+=randi_range(-10,10)
	global_position=pos
	show()
	label.text=text
	await Util.wait_until(2)
	hide()
	queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
