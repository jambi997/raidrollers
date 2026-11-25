extends Resource
class_name res_warband

@export var units:Array[res_entity]=[]
@export var items:Array[res_item]=[]
#@export var 
#@export var limit

func add_unit_to_wb(unit:res_entity):
	units.append(unit)

func gain_items(titems:Array[res_item]):
	items+=titems

func distribute_xp(amount=1):
	for unit in units:
		unit.gain_xp(amount)
