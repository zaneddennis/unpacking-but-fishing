extends Marker2D
class_name Nest


@export var species: Species
# amount
# depth


func _ready() -> void:
	if species:
		$Label.text = "<%s>" % species.name
