extends Node2D
class_name Level


@export var chapter: int


func _ready() -> void:
	$Content.text = "Chapter %d: main level" % chapter

func _process(delta: float) -> void:
	#prints("MPos:", get_local_mouse_position())
	#prints("\tShore Pos:", $World/Shore/Shoreline.curve.get_closest_point(get_local_mouse_position()))
	pass


func _on_complete_button_pressed() -> void:
	Globals.game_status["chapter"] = chapter + 1
	FileUtil.SaveSaveData(Globals.game_status)
	TransitionManager.GoToOutro(chapter)
