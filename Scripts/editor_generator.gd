extends Control

signal on_generate(d: EventData)

var cur_data : EventData

func update(d: EventData) -> void:
	cur_data = d
	%EditTrialNum.text = str(cur_data.NumTrials)
	%EditRandom.button_pressed = cur_data.Randomize
	%EditRandoSeed.text = str(cur_data.RandoSeed)
	%EditMeshOccur.text = str(cur_data.MeshOccur)
	%EditPosOccur.text = str(cur_data.PositionOccur)
	%EditRotOccur.text = str(cur_data.PositionOccur)
	
	var string : String = ""
	for s in cur_data.Meshes:
		string += s + ";"
	%EditMeshNum.text = string
	
	string = ""
	for i in cur_data.Positions:
		string += str(i) + ";"
	%EditPosNum.text = string
	
	string = ""
	for s in cur_data.Rotations:
		string += s + ";"
	%EditRotNum.text = string

func _on_generate_pressed() -> void:
	#Fill ItemEvents with empty/default res data
	cur_data.events.clear()
	for x in cur_data.NumTrials:
		cur_data.events.append(ItemEvent.new())
	
	#Initialize meshes
	var i : int = 0  #Constant track of which event in entire array we're at right now
	for a in cur_data.Meshes:
		for b in cur_data.MeshOccur:
			cur_data.events[i].mesh = a
			i += 1 #Move to next event and change it
	
	#Initialize item id (positions)
	i = 0 #Reuse i again
	for c in cur_data.Positions:
		for d in cur_data.PositionOccur:
			cur_data.events[i].item_id = c
			i += 1
	
	#Initialize rotations
	i = 0 #Reuse i again
	for e in cur_data.Rotations:
		for f in cur_data.RotationOccur:
			cur_data.events[i].rotation = e
			i += 1
	
	#Randomize array if desired
	if cur_data.Randomize:
		seed(cur_data.RandoSeed)
		cur_data.events.shuffle()
	
	on_generate.emit(cur_data)

func text_update(new_text: String, index: int) -> void:
	match index:
		0: #EditTrialNum
			cur_data.NumTrials = abs(int(new_text))
		1: #EditRandoSeed
			cur_data.RandoSeed = int(new_text)
		2: #EditMeshNum
			#TODO: verify Meshes is configured correctly
			cur_data.Meshes = new_text.split(";")
		3: #EditMeshOccur
			cur_data.MeshOccur = abs(int(new_text))
		4: #EditPosNum
			#TODO: verify Positions is configured correctly
			cur_data.Positions = new_text.split(";")
		5: #EditPosOccur
			cur_data.PosOccur = abs(int(new_text))
		6: #EditRotNum
			#TODO: verify Rotations is configured correctly
			cur_data.Rotations = new_text.split(";")
		7: #EditRotOccur
			cur_data.RotOccur = abs(int(new_text))

func _on_edit_random_toggled(toggled_on: bool) -> void:
	cur_data.Randomize = toggled_on
