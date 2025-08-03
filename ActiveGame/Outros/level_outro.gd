extends Node
class_name LevelOutro


@export var chapter: int


func _ready() -> void:
	$Sample.text = "Sample text: chapter %d outro" % chapter


func _on_complete_pressed() -> void:
	if chapter >= Globals.NUM_CHAPTERS:
		TransitionManager.GoToEnd()
	else:
		TransitionManager.GoToIntro(chapter + 1)
