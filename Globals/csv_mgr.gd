class_name CsvManager extends Node
#CsvMgr handles taking an input array of data and parsing it into a valid CSV file.

##The name of the CSV file to save.
var file_name : String
##The data to process into the CSV file.
var file_data : Array[Variant]
##The processed data from file_data, as Strings.
var file_strings : PackedStringArray
##The type of data processed from file_data.
var file_type : int = 0
##The size of each CSV line, based on type of processed data.
var line_size : int = 0

##Begin the process of making and saving the CSV file.
##The first element of Variant array d determines how data is processed and formatted.
##Ensure all elements of d are of the same type as element 0 in d.
func save_csv(n: String, d: Array[Variant]) -> void:
	#Store name and data to be used later
	file_name = n
	file_data = d
	
	#Process data into file_strings PackedStringArray, based on type of element 0 of data
	if file_data[0] is TrialEvent:
		parse_trials()
	elif file_data[0] is String:
		parse_dummy_test()
	elif file_data[0] is ItemEvent:
		parse_items()
	
	#Initialize file to save to
	var file : FileAccess
	if FileAccess.file_exists("user://csv/" + file_name + ".csv"):
		file = FileAccess.open("user://csv/" + file_name + ".csv", FileAccess.WRITE_READ)
	else:
		file = FileAccess.open("user://csv/" + file_name + ".csv", FileAccess.WRITE)
		file.store_csv_line(get_csv_head())
		file.seek_end()
	
	#Step through strings to create then store each line, based on line size
	var step : int = 0
	var id : int = 0
	var new : PackedStringArray
	for x in file_strings:
		new.append(file_strings[id])
		step += 1
		id += 1
		if step > line_size:
			step = 0
			file.store_csv_line(new)
			file.seek_end()
			new.clear()
	
	#Close the file to save it
	file.close()

##Returns the header (first row) for this CSV file, based on file_type (set elsewhere).
func get_csv_head() -> PackedStringArray:
	match file_type:
		0: #TrialEvent CSV type
			return ["Frame", "Game Time", "What", "LHand Transform", "LHand Velocity", "RHand Transform", "RHand Velocity", "Camera Transform"]
		1: #Test CSV type
			return ["Name", "ID", "Color"]
		2: #ItemEvent CSV type
			return ["Item ID", "Mesh", "Rotation", "TimeRise", "TimeWait", "TimeFall", "TimeDelay"]
	
	#If file_type is not in set range, push warning and return empty header
	push_warning("Type ID " + str(file_type) + "not defined; what is it?")
	return [""]

##Parse file_data as TrialEvents, with data appended to file_strings.
func parse_trials() -> void:
	file_type = 0
	line_size = 7
	for x in file_data:
		var array = [x.frame, x.game_time, x.what, x.hand_left_transform, x.hand_left_velocity, 
		x.hand_right_transform, x.hand_right_velocity, x.cam_transform]
		for i in array:
			file_strings.append(str(i))

##Parse Strings for CSV file testing, from test_csv.gd
func parse_dummy_test() -> void:
	file_type = 1
	line_size = 2
	file_strings = file_data

##Parse file_data as ItemEvents, with data appended to file_strings.
func parse_items() -> void:
	file_type = 2
	line_size = 6
	for x in file_data:
		var array = [x.item_id, x.mesh, x.rotation, x.time_rise, x.time_wait, x.time_fall, x.time_delay]
		for i in array:
			file_strings.append(str(i))
