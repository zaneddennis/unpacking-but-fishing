extends CanvasLayer
class_name UIManager


@export var player: Player


func _process(delta: float) -> void:
	UpdateLineOut()


func UpdateLineOut():
	$LineOut.text = "Line Out: " + str(player.line_out)  # TODO: convert to TBD unit
