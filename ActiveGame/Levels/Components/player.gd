extends Sprite2D
class_name Player


@export var bait: Bait
@export var line: Line2D


const POWER_INC_SPEED = 0.75  # power % per second
const REEL_SPEED = 128


enum INPUT_MODE{PRECAST, POWER, CAST, REEL}
var input_mode: INPUT_MODE = INPUT_MODE.PRECAST

# precast
var potential_position: Vector2

# reel
var line_out: float = 0.0


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	$InputMode.text = INPUT_MODE.keys()[input_mode]
	
	line_out = $Rod/RodEndMarker.global_position.distance_to(bait.global_position)  # TODO: slack
	line.set_points([
		$Rod/RodEndMarker.global_position,
		bait.global_position
	])
	
	match input_mode:
		INPUT_MODE.PRECAST:
			ProcessPreCastInput()
		
		INPUT_MODE.POWER:
			ProcessPowerInput(delta)
		
		INPUT_MODE.CAST:
			pass  # do nothing?
		
		INPUT_MODE.REEL:
			ProcessReelInput(delta)
		
		_:
			assert(false)


func ProcessPreCastInput():
	# move player feet
	if potential_position and Input.is_action_just_pressed("move_or_reel"):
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
		bait.Cast(Vector2.from_angle($Rod.rotation), $PowerBar.value)
		input_mode = INPUT_MODE.CAST

func ProcessReelInput(delta: float):
	# aim rod
	var m_angle = $RodMarker.get_local_mouse_position().angle()
	if m_angle < 0:
		$Rod.rotation = m_angle
	
	# reel line
	if Input.is_action_pressed("move_or_reel"):
		var dir = bait.global_position.direction_to($Rod/RodEndMarker.global_position)
		bait.Reel(dir * REEL_SPEED)
	else:
		bait.Reel(Vector2.ZERO)
	
	if line_out <= 4.0:
		input_mode = INPUT_MODE.PRECAST
		bait.Retrieve()


func _on_bait_end_cast() -> void:
	input_mode = INPUT_MODE.REEL
	$PowerBar.hide()
