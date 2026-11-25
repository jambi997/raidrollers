extends Control

class_name ui_character_sheet
@export var charmarker:Marker2D
@export var infocontainer:GridContainer

func clean():
	for kids in get_children():
		for grandkids in kids.get_children():
			grandkids.queue_free()


		

func display_character(charsheet:res_entity):
	clean()
	var char:base_character= charsheet.get_body()
	char.scale*=3
	char.set_up_char(charsheet)
	charmarker.add_child(char)
	var charname=Label.new()
	charname.text=charsheet.name
	if charsheet.cclass!=null:
		charname.text+="\n"+charsheet.cclass.name
	infocontainer.add_child(charname)
	var detaillabel=Label.new()
	var display_stats:=["lvl"]+Autoload.stats.keys()
	for stat in display_stats:
		detaillabel.text+=stat+" "+ str(charsheet[stat])+"\n"
	infocontainer.add_child(detaillabel)
