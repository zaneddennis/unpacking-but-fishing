extends CharacterBody2D
class_name Bait


const MAX_THROW_POWER = 512.0
const MIN_THROW_POWER = 256.0
const THROW_DRAG = 256.0


func _physics_process(delta: float) -> void:
	var speed = velocity.length()
	velocity = velocity.normalized() * (velocity.length() - THROW_DRAG*delta)
	
	move_and_slide()
	
	if velocity.length() <= 4.0:
		velocity = Vector2.ZERO


func SetVelocity(dir: Vector2, power_pct: float):
	var power = MIN_THROW_POWER + power_pct * (MAX_THROW_POWER - MIN_THROW_POWER)
	velocity = dir * power
