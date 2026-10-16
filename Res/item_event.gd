class_name ItemEvent extends Resource

##The Item this Event is for.
@export var item_id : int
##The action the Item should do.
@export var action : String
##The time it takes to perform action.
@export var time : float
##The rotation of the Item, if action is "rise".
@export var rotation : Vector3
##The mesh to switch to, if action is "rise".
@export var mesh_id : int
