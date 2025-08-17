extends Resource
class_name Species


@export var name: String


func _to_string() -> String:
	return "<Species:%s>" % name.to_snake_case()
