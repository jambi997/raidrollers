extends Resource
class_name res_item
@export var name:String
#@export var ability:Script
@export var armor:Dictionary[Autoload.damage_types,int]={
	0:0,
	1:0,
	2:0,
	3:0,
	4:0,
	5:0,
	6:0,
	7:0,
}
@export var evasion=0
@export var ability:res_ability
@export var extra_abilities:Array[res_ability]=[]
@export_range(0,2) var required_hand=0
@export var requirement:Dictionary[String,int]={
	"strength":0,
	"dexterity":0,
	"resilience":0,
	"wisdom":0,
	"inteligence":0,
	"charisma":0
}
enum item_types{
	weapon,
	armor,
	helmet,
	consumable,
	trinket
}
@export var item_type:item_types
@export var texture:Texture2D

func set_up(owner_char:base_character):
	#owner_char.armor.merge(armor)
	for type in armor.keys():
		owner_char.armor[type]+=armor[type]
	owner_char.evasion+=evasion
