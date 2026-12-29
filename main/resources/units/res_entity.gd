extends Resource
class_name res_entity

@export var name:String="Unnamed"
@export var cclass:res_class
@export var abilities:Array[res_ability]=[]
@export_file("*.tscn") var passives:Array[String]=[]
#@export var max_health:int=10
@export var lvl=1
var xp =0
@export var resource_type:Autoload.resource_types
@export var race:res_race
#@export var extra_exhaustion=0
@export var strength:int=1
@export var dexterity:int=1
@export var resilience:int=1
@export var wisdom:int=1
@export var inteligence:int=1
@export var charisma:int=1
@export var size:int=1
@export var items:Array[res_item]=[]
@export var resistances:Dictionary[Autoload.damage_types,int]={
	0:0,
	1:0,
	2:0,
	3:0,
	4:0,
	5:0,
	6:0,
	7:0
}
@export_file("*.tscn") var body
@export var texture:Texture
@export var weapon_limit=2
var armor_limit=1
@export var trinket_limit=3
@export var consumable_limit=2
@export var skill_point=1
@export var passive_point=0
@export var subclass_point=0
@export var atribute_point=0

func gain_stat(stat:String,amount=1):
	self[stat]+=amount

func gain_stat_from_apoint(stat:String,amount=1):
	gain_stat(stat,amount)
	atribute_point-=amount
	
func gain_race_body():
	if race==null:
		return
	if body==null:
		body=race.body
	if texture==null:
		texture=race.textures.pick_random()


func spill_stats():
	var stats=Autoload.stats.keys()
	for i in int(lvl/2):
		if Util.dice(20)>1:
			self[stats.pick_random()]+=1
		else:
			pass
			#if is_instance_valid()
			var rand=resistances.keys().pick_random()  #int(Autoload.damage_types.values().pick_random())
			#if is_instance_valid(resistances[rand]):
			resistances[rand]+=1
			#else:
				#resistances
	pass

func get_body()->base_character:
	return load(body).instantiate()

func lvl_up(amount):
	if lvl>=60:
		return
	lvl+=1
	if cclass!=null:
		##do class specific rewards
		#if cclass.lvl_rewards[lvl]!=null:
			
		pass
	if lvl==10:
		subclass_point+=1
	elif lvl%6==0:
		skill_point+=1
	elif lvl%3==0:
		passive_point+=1
	#else:
	atribute_point+=1

func gain_xp(amount:int):
	xp+=amount
	var lvl_limit=lvl*10
	print("xp gained",xp, " lvl ",lvl)
	if xp>lvl_limit:
		lvl_up(1)
		xp-=lvl_limit
		#xp/=2
		gain_xp(0)
