extends Node2D
class_name Level


@export var chapter: int
@export var shore_max_height: int
@export var shore_min_height: int
@export var shore_min_x: int
@export var shore_max_x: int

@onready var player: Player = $World/Shore/Player
@onready var player_silhouette: Sprite2D = $World/Shore/PlayerSilhouette


func _ready() -> void:
	$Content.text = "Chapter %d: main level" % chapter

func _process(delta: float) -> void:
	
	# TODO: use distance to curve closest point rather than max/min values
	if player.input_mode == Player.INPUT_MODE.PRECAST:
		var m_pos = get_local_mouse_position()
		if m_pos.x > shore_min_x and m_pos.x < shore_max_x and m_pos.y > shore_max_height and m_pos.y < shore_min_height:
			var new_pos = $World/Shore/Shoreline.curve.get_closest_point(m_pos)
			player_silhouette.position = new_pos
			player.potential_position = new_pos
			player_silhouette.show()
		else:
			player.potential_position = Vector2.ZERO
			player_silhouette.hide()
	
	ProcessBait()


func ProcessBait():
	if player.input_mode == Player.INPUT_MODE.PRECAST:
		$World/Bait.global_position = $World/Shore/Player/Rod/RodEndMarker.global_position
	
	if $World/Bait.mode == Bait.MODE.WATER:
		$World/Bait.bite_probs = CalcBiteProbsBASELINE()


func CalcBiteProbsBASELINE() -> Dictionary[Species, float]:
	return {
		preload("res://ActiveGame/Levels/Components/Data/Species/species_bluegill.tres"): 0.25,  # bites per second
		preload("res://ActiveGame/Levels/Components/Data/Species/species_largemouth.tres"): 0.25
	}

# sub of probabilities must be <1
func CalcBiteProbs() -> Dictionary[Species, float]:
	var result: Dictionary[Species, float] = {}
	
	var bait: Bait = $World/Bait
	for nest: Nest in $World/Water/Nests.get_children():
		var dist = bait.global_position.distance_to(nest.global_position)
		result[nest.species] = dist
	
	return result


# TODO: move to UI Manager
func _on_complete_button_pressed() -> void:
	Globals.game_status["chapter"] = chapter + 1
	FileUtil.SaveSaveData(Globals.game_status)
	TransitionManager.GoToOutro(chapter)
