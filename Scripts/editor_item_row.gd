class_name EditorItemRow extends Control

signal edit(row_id: int, event_id: int, event: ItemEvent, btn: EditorEvBtn)

@export var container : HBoxContainer
@export var Name : String = "Item 1"
@export var ItemId : int = 0
@export var Icon : Texture

var buttons : Array[EditorEvBtn]
var events : Array[ItemEvent]

func _ready() -> void:
	%Name.text = Name
	%Icon.texture = Icon

func _on_new_pressed() -> void:
	var new : ItemEvent = ItemEvent.new()
	new.item_id = ItemId
	make_button(new)

func make_button(data: ItemEvent) -> void:
	var spawn = load("res://Scenes/Hud/editor_ev_btn.tscn")
	var inst = spawn.instantiate()
	container.add_child(inst)
	inst.connect("ev_edit", ev_edit)
	inst.connect("ev_delete", ev_delete)
	buttons.append(inst)
	events.append(data)
	inst.update(data)
	
	var i : int = 0
	for c in container.get_children():
		c.id = i
		i += 1

func ev_edit(i: int) -> void:
	edit.emit(ItemId, i, events[i], container.get_child(i))

func ev_delete(id: int) -> void:
	events.remove_at(id)
	container.get_child(id).queue_free()
	var i : int = 0
	for c in container.get_children():
		c.id = i
		i += 1

func update_button(event_id: int, event: ItemEvent) -> void:
	events[event_id] = event
	container.get_child(event_id).update(event)
