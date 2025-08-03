extends Node
class_name FileUtil


static func SaveDataExists() -> bool:
	var dir = DirAccess.open("user://")
	return dir.dir_exists("save_data")


static func SetupNewGame() -> Dictionary:
	var dir = DirAccess.open("user://")
	assert(not dir.dir_exists("save_data"))
	dir.make_dir("save_data")
	
	var save_dict = {
		"chapter": 1
	}
	SaveSaveData(save_dict)
	return save_dict


static func SaveSaveData(data: Dictionary):
	var save_file = FileAccess.open("user://save_data/data.json", FileAccess.WRITE)
	save_file.store_string(JSON.stringify(data, "\t"))


static func LoadSaveData() -> Dictionary:
	var save_file = FileAccess.open("user://save_data/data.json", FileAccess.READ)
	return JSON.parse_string(save_file.get_as_text())
