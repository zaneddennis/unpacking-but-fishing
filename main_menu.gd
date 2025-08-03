extends CanvasLayer
class_name MainMenu


func _ready() -> void:
	if FileUtil.SaveDataExists():
		print("User data exists")
		$VBoxContainer/New.hide()
		$VBoxContainer/Continue.show()
	else:
		print("No user data detected")
		$VBoxContainer/Continue.hide()
		$VBoxContainer/New.show()


func _on_continue_pressed() -> void:
	TransitionManager.ContinueGame()

func _on_new_pressed() -> void:
	TransitionManager.NewGame()

func _on_exit_pressed() -> void:
	get_tree().quit()
