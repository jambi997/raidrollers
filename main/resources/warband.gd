extends Resource
class_name res_warband

@export var units:Array[res_entity]=[]
@export var items:Array=[]
#@export var 
#@export var limit

func add_unit_to_wb(unit:res_entity):
	units.append(unit)
