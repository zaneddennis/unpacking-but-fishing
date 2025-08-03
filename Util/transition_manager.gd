extends Node


var save_data: Dictionary

# TODO
func GoToIntro(chapter: int):
	get_tree().change_scene_to_file("res://ActiveGame/Intros/level_intro_%d.tscn" % chapter)

func GoToLevel(chapter: int):
	get_tree().change_scene_to_file("res://ActiveGame/Levels/level_%d.tscn" % chapter)

func GoToOutro(chapter: int):
	get_tree().change_scene_to_file("res://ActiveGame/Outros/level_outro_%d.tscn" % chapter)

func GoToEnd():
	get_tree().change_scene_to_file("res://ActiveGame/the_end.tscn")


func NewGame():
	save_data = FileUtil.SetupNewGame()
	Globals.game_status = save_data
	GoToIntro(1)


func ContinueGame():
	save_data = FileUtil.LoadSaveData()
	Globals.game_status = save_data
	GoToIntro(save_data["chapter"])
