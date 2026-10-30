class_name ItemEvent extends Resource

##The Item this Event is for.
@export var item_id : int = 0
##The action the Item should do.
@export var action : String = "wait"
##The time it takes to perform action.
@export var time : float = 1.0
##The rotation of the Item, if action is "rise".
@export var rotation : String
##The mesh to switch to, if action is "rise".
@export var mesh : String
