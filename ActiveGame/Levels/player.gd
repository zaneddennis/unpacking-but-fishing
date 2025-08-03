extends Sprite2D
class_name Player


enum INPUT_MODE{PRECAST, CAST, REEL}
var input_mode: INPUT_MODE = INPUT_MODE.PRECAST


func _process(delta: float) -> void:
	match input_mode:
		INPUT_MODE.PRECAST:
			ProcessPreCastInput()
		
		INPUT_MODE.CAST:
			pass
		
		INPUT_MODE.REEL:
			pass
		
		_:
			assert(false)


func ProcessPreCastInput():
	pass
