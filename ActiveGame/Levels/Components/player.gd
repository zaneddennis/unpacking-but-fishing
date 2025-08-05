extends Sprite2D
class_name Player


@export var bait: Bait


const POWER_INC_SPEED = 0.75  # power % per second


enum INPUT_MODE{PRECAST, POWER, CAST, REEL}
var input_mode: INPUT_MODE = INPUT_MODE.PRECAST

var potential_position: Vector2


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	match input_mode:
		INPUT_MODE.PRECAST:
			ProcessPreCastInput()
		
		INPUT_MODE.POWER:
			ProcessPowerInput(delta)
		
		INPUT_MODE.CAST:
			pass  # do nothing?
		
		INPUT_MODE.REEL:
			pass
		
		_:
			assert(false)


func ProcessPreCastInput():
	# move player feet
	if potential_position and Input.is_action_just_pressed("move_player"):
		position = potential_position
	
	# aim rod
	var m_angle = $RodMarker.get_local_mouse_position().angle()
	if m_angle < 0:
		$Rod.rotation = m_angle
	
	if Input.is_action_pressed("power"):
		$PowerBar.value = 0.0
		
		input_mode = INPUT_MODE.POWER
		$PowerBar.show()


func ProcessPowerInput(delta: float):
	$PowerBar.value += POWER_INC_SPEED * delta
	
	if Input.is_action_just_released("power"):
		var dir = $Rod.rotation
		bait.SetVelocity(Vector2.from_angle($Rod.rotation), $PowerBar.value)
		input_mode = INPUT_MODE.CAST
