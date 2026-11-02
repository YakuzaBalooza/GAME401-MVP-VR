extends Control

signal on_generate(d: EventData)

var cur_data : EventData

func update(d: EventData) -> void:
	cur_data = d
	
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
	
	#Fill ItemEvents with empty/default res data
	cur_data.events.clear()
	for x in cur_data.NumTrials:
		cur_data.events.append(ItemEvent.new())
	
	#Apply mesh data
	var mesh_id : int = 0
	for x in cur_data.events:
		x.mesh = cur_data.Meshes[mesh_id]
		mesh_id += 1
		if mesh_id >= cur_data.Meshes.size(): mesh_id = 0
	
	#Apply rotation data
	var rot_id : int = 0
	for x in cur_data.events:
		x.rotation = cur_data.Rotations[rot_id]
		rot_id += 1
		if rot_id >= cur_data.Rotations.size(): rot_id = 0
	
	#Emit signal with new data, other scripts in Editor handle saving data
	on_generate.emit(cur_data)
