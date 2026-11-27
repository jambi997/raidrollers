extends PanelContainer
class_name ui_selector
@export var title:Label
@export var text:Label
@export var select_button:Button
# Called when the node enters the scene tree for the first time.
#func display_info(title,)
signal done

func display_ability_selector(tability:res_ability,tchar:res_entity):
	title.text = tability.name
	text.text=""
	for kw in tability.keywords:
		text.text+=Autoload.keywords.keys()[kw]+"\n"
	#await done
	#return tability

func _on_button_pressed() -> void:
	done.emit()
	pass # Replace with function body.
