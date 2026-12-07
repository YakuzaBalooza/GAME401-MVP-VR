extends Control

##Emitted when data has been generated.
signal on_generate(d: EventData)
##Current EventData being worked with.
var cur_data : EventData
##Errors that were encountered during generation process.
var errors : Array[String]

func _ready() -> void:
	#Initialize with empty EventData and reset error logic to default (empty)
	cur_data = EventData.new()
	%Error.hide()
	errors.clear()

##Updates TextEdit's text based on generation variables in current EventData.
func update_text() -> void:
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

##Determines if generation data is valid.[br]
##If it is, return true and set up EventData for generation.[br]
##Else, return false and prompt an error for the data that is invalid.
func determine_generation() -> void:
	var string : String = %TextEdit.text #Save TextEdit text to local var for convenience
	errors.clear()
	$AnimationPlayer.stop()
	
	#First check that we have the right slice count (parameters) present.
	#If not, return error.
	var a : int = string.get_slice_count(";")
	var b : int = %TextEdit.placeholder_text.get_slice_count(";")
	if a != b:
		var e := "Incorrect parameter count, expected %s but got %s instead."
		e = e % [str(b), str(a)]
		errors.append(e)
	#If correct param count present, check to ensure last param isn't empty.
	#If it is empty, then it is deemed invalid and returns error.
	elif string.get_slice(";", string.get_slice_count(";")-1).is_empty():
		errors.append("Last parameter is empty, please provide valid input.")
	
	#NumTrials is absolute of slice 0's number, converted to an integer.
	var num : String = string.get_slice(";", 0)
	if num.is_valid_int() or num.is_valid_float():
		cur_data.NumTrials = abs(int(num))
	else:
		errors.append("Number of trials is not a number.")
	
	#Randomize should be boolean gotten from slice 1's number, which can be 0 or 1.
	#Clamp slice number to a max of 1 before converting to boolean, to prevent error.
	var gen_randomize : int = abs(int(string.get_slice(";", 1)))
	gen_randomize = clamp(gen_randomize, 0, 1)
	cur_data.Randomize = bool(gen_randomize)
	
	#RandoSeed is slice 2's number, converted to an integer.
	#We don't abs() it since seeds can also be negative, nor do we clamp it.
	var rando_seed : String = string.get_slice(";", 2)
	if rando_seed.is_valid_int() or rando_seed.is_valid_float():
		cur_data.RandoSeed = int(string.get_slice(";", 2))
	else:
		errors.append("Randomization seed is not a number.")
	
	#Clear Meshes, then loop and append string slices (comma delimiter)
	cur_data.Meshes.clear()
	var mesh_string : String = string.get_slice(";", 3)
	var mesh_error : PackedStringArray
	var i : int = 0
	for s in mesh_string.get_slice_count(","):
		#First ensure mesh exists in MeshData; if it doesn't, add to list of invalid meshes.
		var mesh : String = (mesh_string.get_slice(",", i))
		if (Data.MeshRes.has(mesh)):
			cur_data.Meshes.append(mesh)
		else:
			mesh_error.append(mesh)
		i += 1
	#If we had invalid meshes, return error with list of meshes.
	if mesh_error.size() > 0:
		errors.append("The following meshes are invalid: " + str(mesh_error))
	
	#Clear Rotations, then loop and append string slices (comma delimiter)
	cur_data.Rotations.clear()
	var rot_string : String = string.get_slice(";", 4)
	var rot_error : PackedStringArray
	i = 0
	for s in rot_string.get_slice_count(","):
		#First ensure rotation exists in RotData; if it doesn't, add to list of invalid rotations.
		var rot : String = (rot_string.get_slice(",", i))
		if (Data.Rotations.has(rot)):
			cur_data.Rotations.append(rot)
		else:
			rot_error.append(rot)
		i += 1
	#If we had invalid meshes, return error with list of meshes.
	if rot_error.size() > 0:
		errors.append("The following rotations are invalid: " + str(rot_error))
	
	#Check that ItemActDelay is a number, if not return error.
	num = (string.get_slice(";", 5))
	if num.is_valid_float():
		cur_data.ItemActDelay = abs(float(num))
	else:
		errors.append("Item action delay is not a number.")
	
	#Check that ItemActScale is a number, if not return error.
	num = (string.get_slice(";", 6))
	if num.is_valid_float():
		cur_data.ItemActScale = abs(float(num))
	else:
		errors.append("Item action scale is not a number.")
	
	%Error.hide()

func _on_generate_pressed() -> void:
	determine_generation() #Set vars for generation in cur_data
	
	#If we found some error when trying to generate data, print error and stop this function.
	if errors.size() > 0:
		var text : String = ""
		for e in errors:
			text += e
			text += "\n"
		text = text.left(text.length() - 1)
		%Error.text = text
		%Error.show()
		$AnimationPlayer.play("Error")
		return
	
	#Otherwise, if no errors were found, continue as normal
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
	
	try_shuffle_data() #Attempt to shuffle data, if Randomize is enabled
	
	#Apply mesh data
	var mesh_id : int = 0
	for x in cur_data.events:
		x.mesh = cur_data.Meshes[mesh_id]
		mesh_id += 1
		if mesh_id >= cur_data.Meshes.size(): mesh_id = 0
	
	try_shuffle_data() #Attempt to shuffle data, if Randomize is enabled
	
	#Apply rotation data
	var rot_id : int = 0
	for x in cur_data.events:
		x.rotation = cur_data.Rotations[rot_id]
		rot_id += 1
		if rot_id >= cur_data.Rotations.size(): rot_id = 0
	
	try_shuffle_data() #Attempt to shuffle data, if Randomize is enabled
	
	cur_data.date = Time.get_date_string_from_system()
	
	#Emit signal with new data, other scripts in Editor handle saving data
	on_generate.emit(cur_data)

##Attempt to shuffle data, if Randomize is true (1).
func try_shuffle_data() -> void:
	if cur_data.Randomize:
		seed(cur_data.RandoSeed)
		cur_data.events.shuffle()

##Randomly create generation variables, then update display text to match.
func _on_random_pressed() -> void:
	#Randomize numerics
	cur_data.NumTrials = randi_range(1,100)
	cur_data.Randomize = bool(randi_range(0,1))
	cur_data.RandoSeed = randi_range(0,999)
	#Seed rando seed, so rand_range is predictable
	seed(cur_data.RandoSeed)
	
	#Clear then set Meshes
	cur_data.Meshes.clear()
	var meshes : Array[String] = Data.MeshRes.keys()
	for i in randi_range(1,meshes.size()-1):
		var s : String = meshes.pick_random()
		cur_data.Meshes.append(s)
		meshes.erase(s)
	
	#Clear then set Rotations
	cur_data.Rotations.clear()
	var rots : Array[String] = Data.Rotations.keys()
	for i in randi_range(1,rots.size()-1):
		var s : String = rots.pick_random()
		cur_data.Rotations.append(s)
		rots.erase(s)
	
	#Random float in range, rounded to nearest hundredths place
	cur_data.ItemActScale = Global.round_to_dec(randf_range(0.5, 2.0), 2)
	cur_data.ItemActDelay = Global.round_to_dec(randf_range(2.0, 5.0), 2)
	
	#Finally, update displayed text (which is used when making data and saving)
	update_text()
