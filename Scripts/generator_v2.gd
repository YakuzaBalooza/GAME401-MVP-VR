extends Control

signal on_generate(d: EventData)

var cur_data : EventData
@export var mesh_data : MeshData
@export var rot_data : RotData

func _ready() -> void:
	cur_data = EventData.new()

func update_text() -> void:
	#Determine text to overwrite in TextEdit, based on new generation vars
	var s : String = ""
	s += str(cur_data.NumTrials) + ";"
	s += str(int(cur_data.Randomize)) + ";"
	s += str(cur_data.RandoSeed) + ";"
	for m in cur_data.Meshes: #Loop and add mesh strings with appended comma
		s += m + ","
	s = s.left(-1) #Correct and remove last comma from loop
	s += ";"
	for r in cur_data.Rotations: #Loop and add rotation strings with appended comma
		s += r + ","
	s = s.left(-1) #Correct and remove last comma from loop
	s += ";"
	s += str(cur_data.ItemActScale)
	s += ";"
	s += str(cur_data.ItemActDelay)
	%TextEdit.text = s

func determine_generation() -> void:
	var string : String = %TextEdit.text #Save TextEdit text to local var for convenience
	
	#Save ints/bools first
	cur_data.NumTrials = int(string.get_slice(";", 0))
	cur_data.Randomize = bool(int(string.get_slice(";", 1)))
	cur_data.RandoSeed = int(string.get_slice(";", 2))
	
	#Clear Meshes, then loop and append string slices (comma delimiter)
	cur_data.Meshes.clear()
	var mesh_string : String = string.get_slice(";", 3)
	var i : int = 0
	for s in mesh_string.get_slice_count(","):
		cur_data.Meshes.append(mesh_string.get_slice(",", i))
		i += 1
	
	#Clear Rotations, then loop and append string slices (comma delimiter)
	cur_data.Rotations.clear()
	var rot_string : String = string.get_slice(";", 4)
	i = 0
	for s in rot_string.get_slice_count(","):
		cur_data.Rotations.append(rot_string.get_slice(",", i))
		i += 1

func _on_generate_pressed() -> void:
	determine_generation() #Set vars for generation in cur_data
	cur_data.name = %TextEdit.text
	
	#Fill ItemEvents with empty/default res data
	cur_data.events.clear()
	for x in cur_data.NumTrials-1:
		var new : ItemEvent = ItemEvent.new()
		#Set timers in ItemEvent, since Items already use those (more convenient than more rewrites)
		new.time_rise *= cur_data.ItemActScale
		new.time_wait *= cur_data.ItemActScale
		new.time_fall *= cur_data.ItemActScale
		cur_data.events.append(new)
	
	#Assign item id to res data
	var item_id : int = 0
	for x in cur_data.events:
		x.item_id = item_id
		item_id += 1
		if item_id >= 9: item_id = 0
	
	try_shuffle_data()
	
	#Apply mesh data
	var mesh_id : int = 0
	for x in cur_data.events:
		x.mesh = cur_data.Meshes[mesh_id]
		mesh_id += 1
		if mesh_id >= cur_data.Meshes.size(): mesh_id = 0
	
	try_shuffle_data()
	
	#Apply rotation data
	var rot_id : int = 0
	for x in cur_data.events:
		x.rotation = cur_data.Rotations[rot_id]
		rot_id += 1
		if rot_id >= cur_data.Rotations.size(): rot_id = 0
	
	try_shuffle_data()
	
	#Emit signal with new data, other scripts in Editor handle saving data
	on_generate.emit(cur_data)

func try_shuffle_data() -> void:
	if cur_data.Randomize:
		seed(cur_data.RandoSeed)
		cur_data.events.shuffle()

func _on_random_pressed() -> void:
	cur_data.NumTrials = randi_range(1,100)
	cur_data.Randomize = bool(randi_range(0,1))
	cur_data.RandoSeed = randi_range(0,999)
	seed(cur_data.RandoSeed)
	
	cur_data.Meshes.clear()
	var meshes : Array[String] = mesh_data.MeshRes.keys()
	for i in randi_range(1,meshes.size()-1):
		var s : String = meshes.pick_random()
		cur_data.Meshes.append(s)
		meshes.erase(s)
	
	cur_data.Rotations.clear()
	var rots : Array[String] = rot_data.Rotations.keys()
	for i in randi_range(1,rots.size()-1):
		var s : String = rots.pick_random()
		cur_data.Rotations.append(s)
		rots.erase(s)
	
	cur_data.ItemActScale = randf_range(0.5, 2.0)
	cur_data.ItemActDelay = randf_range(2.0, 5.0)
	
	update_text()
