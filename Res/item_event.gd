class_name ItemEvent extends Resource
#ItemEvent holds information used by an Item to do gameplay actions.

##The Item this Event is for.
@export var item_id : int = 0
##The mesh to switch to, if action is "rise".
@export var mesh : String
##The rotation of the Item, if action is "rise".
@export var rotation : String

@export_group("Timers")
##The time it takes this Item to rise.
@export var time_rise : float = 1.0
##The time this Item will stay up for.
@export var time_wait : float = 2.0
##The time it takes this Item to fall.
@export var time_fall : float = 1.0
##The delay before Rise (delays Rise) and after Fall (delays next event).
@export var time_delay : float = 2.0
