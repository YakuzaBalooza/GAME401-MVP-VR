extends Control

@export var BoardRef : Node3D

var cur_data : ReplayData
var frame : int = 0
var sim_active : bool = false

func _on_load_pressed() -> void:
	var dialog = FileDialog.new()
	dialog.set_file_mode(FileDialog.FILE_MODE_OPEN_FILE)
	dialog.set_access(FileDialog.ACCESS_FILESYSTEM)
	dialog.set_use_native_dialog(true)
	dialog.connect("file_selected", setup)
	dialog.current_path = OS.get_user_data_dir()
	add_child(dialog)
	dialog.popup_centered_ratio()

func setup(s: String) -> void:
	if s.contains("replay"):
		cur_data = ResourceLoader.load(s)

func _on_start_pressed() -> void:
	if cur_data:
		sim_active = true

func _physics_process(_delta: float) -> void:
	if sim_active:
		if frame >= cur_data.input_test1.size():
			sim_active = false
			print("Replay finished on frame " + str(frame) + ".")
		else:
			process_frame(frame)
			frame += 1

func process_frame(f: int) -> void:
	print("Processing frame " + str(f) + ".")
	for i in range(1, 10):
		if cur_data.get("input_test" + str(i))[f]:
			BoardRef.test_hit(i-1)
	if cur_data.input_testStart[f]:
		BoardRef.start_game()

func _on_reset_pressed() -> void:
	get_tree().reload_current_scene()
