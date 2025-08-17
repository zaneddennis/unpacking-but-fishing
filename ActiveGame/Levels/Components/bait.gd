extends CharacterBody2D
class_name Bait


signal end_cast


const MAX_THROW_POWER = 512.0
const MIN_THROW_POWER = 256.0
const THROW_DRAG = 256.0

enum MODE {ROD, AIR, WATER}
var mode: MODE = MODE.ROD

enum BITE_STATUS {NA, SETTLE, WAIT, NIBBLE, BITE}
var bite_status: BITE_STATUS = BITE_STATUS.NA

var reeling: Vector2 = Vector2.ZERO

var bite_probs: Dictionary[Species, float]


func _physics_process(delta: float) -> void:
	$Mode.text = MODE.keys()[mode]
	$BiteStatus.text = BITE_STATUS.keys()[bite_status]
	$BiteProbs.hide()
	
	match mode:
		MODE.AIR:
			ProcessInAir(delta)
		
		MODE.WATER:
			ProcessInWater(delta)


func ProcessInWater(delta: float):
	velocity = reeling
	
	move_and_slide()
	
	$BiteProbs.text = str(bite_probs)
	$BiteProbs.show()

func ProcessInAir(delta: float):
	velocity = velocity.normalized() * (velocity.length() - THROW_DRAG*delta)
	
	move_and_slide()
	
	if velocity.length() <= 4.0:  # move from air to water
		velocity = Vector2.ZERO
		mode = MODE.WATER
		end_cast.emit()
		bite_status = BITE_STATUS.SETTLE
		$InitialTimer.start()


func Cast(dir: Vector2, power_pct: float):
	var power = MIN_THROW_POWER + power_pct * (MAX_THROW_POWER - MIN_THROW_POWER)
	velocity = dir * power
	mode = MODE.AIR

func Reel(vec: Vector2):
	reeling = vec
	
	# restart bite timers when bait moves
	if vec != Vector2.ZERO:
		bite_status = BITE_STATUS.SETTLE
		$InitialTimer.start()

func Retrieve():
	velocity = Vector2.ZERO
	mode = MODE.ROD
	$TickTimer.stop()


func StartBite():
	bite_status = BITE_STATUS.NIBBLE


func _on_initial_timer_timeout() -> void:
	bite_status = BITE_STATUS.WAIT


func _on_tick_timer_timeout() -> void:
	print("Rolling for bite...")
	var roll = randf()
	print("\t", roll)
	var threshold = 0.0
	for s: Species in bite_probs:
		if roll < threshold + bite_probs[s]:
			print("\tBite! ", s)
			break
		threshold += bite_probs[s]
