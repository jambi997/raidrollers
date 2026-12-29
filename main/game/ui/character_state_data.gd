extends Node2D
class_name base_data_display

@export var healthbar:TextureProgressBar
@export var res_bar:TextureProgressBar
@export var icon_grid:GridContainer
var owner_person:base_character

func clean_icons():
	for icon in icon_grid.get_children():
		icon.queue_free()

func set_up_icon(ticon:Texture,tooltip=""):
	if ticon==null:
		return null
	var icon=TextureRect.new()
	icon.texture=ticon
	#icon.scale=Vector2(0.2,0.2)
	icon.custom_maximum_size=Vector2(4,4)
	icon.tooltip_text=tooltip
	icon_grid.add_child(icon)
	return icon

func set_up(tchar:base_character):
	owner_person=tchar
	tchar.stats_changed.connect(update.bind(tchar))
	if owner_person.character_sheet.resource_type==Autoload.resource_types.mana:
		res_bar.modulate=Color.BLUE
	elif owner_person.character_sheet.resource_type==Autoload.resource_types.rage:
		res_bar.modulate=Color.DARK_RED
	elif owner_person.character_sheet.resource_type==Autoload.resource_types.energy:
		res_bar.modulate=Color.YELLOW
		
	update(tchar)

func update(tchar:base_character):
	clean_icons()
	if tchar.dots!=null:
		icon_grid.custom_minimum_size.y=2
		for dot:base_overtime_effect in tchar.dots.get_children():
			set_up_icon(dot.icon,dot.name)
	else:
		icon_grid.custom_minimum_size.y=0
	healthbar.value=tchar.health
	healthbar.max_value=tchar.max_health
	res_bar.value=tchar.resource
	res_bar.max_value=tchar.max_resource
	pass
