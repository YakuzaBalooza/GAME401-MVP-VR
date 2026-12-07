extends Control
#TestCsv was used exclusively when first ensuring that CsvMgr worked properly.
#As such, you can ignore this file. THis is also why the code is uncommented.
#See CsvMgr for CSV save logic.

#Referenced and adapted logic from:
#https://forum.godotengine.org/t/problem-storing-csv-data-using-fileacces-store-csv-line/49092/7

@export var test : Array[TrialEvent]

func _on_button_pressed() -> void:
	var d : PackedStringArray = %TextEdit.text.replace("\n", ",").split(",")
	CsvMgr.save_csv("test_data", test)

func save() -> void:
	var file : FileAccess
	
	if FileAccess.file_exists('user://test.csv'):
		file = FileAccess.open('user://csv_test.csv', FileAccess.READ_WRITE)
	else:
		file = FileAccess.open('user://csv_test.csv', FileAccess.WRITE)
		file.store_csv_line(["Name", "ID", "Color"])
		file.seek_end()
	
	var s : String = %TextEdit.text
	s = s.replace("\n", ",")
	
	var data : PackedStringArray = s.split(",")
	var step : int = 0
	var line : int = 0
	var new : PackedStringArray
	for x in data:
		new.append(data[step + (line * 3)])
		step += 1
		if step > 2:
			step = 0
			line += 1
			file.store_csv_line(new)
			file.seek_end()
			new.clear()
	
	file.close()
