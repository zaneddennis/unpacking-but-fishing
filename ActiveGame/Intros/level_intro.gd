extends Node
class_name LevelIntro


@export var chapter: int


func _ready() -> void:
	$Sample.text = "Sample text: chapter %d intro" % chapter


func _on_begin_pressed() -> void:
	TransitionManager.GoToLevel(chapter)
