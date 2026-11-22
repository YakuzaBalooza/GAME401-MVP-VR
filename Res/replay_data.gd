class_name ReplayData extends Resource

##The RNG seed used in this replay.
@export var rng_seed : int
##The date this replay was saved. Used only in UI.
@export var date : String
##The length of this replay, in frames.
@export var frames : int

##The events that have occured in this replay, using a nested resource Array.
@export var events : Array[TrialEvent]

##The item events that were used for this play session. Saved for use in Simulator.
@export var item_events : Array[ItemEvent]

@export var controller_transform_left : Array[Transform3D]
@export var controller_transform_right : Array[Transform3D]
@export var camera_transform : Array[Transform3D]
