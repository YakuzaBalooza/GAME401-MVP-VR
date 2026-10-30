class_name EventData extends Resource

##The name given to this resource.
@export var name : String
##The date this resource was made on.
@export var date : String
##The description given to this resource.
@export var description : String
##The Events to perform in this trial.
@export var events : Array[ItemEvent]

@export_group("Generation Vars")
##The number of trials to generate.
@export var NumTrials : int
##Whether to randomize trials or not.
@export var Randomize : bool
##The randomization seed to use, if Randomize is true.
@export var RandoSeed : int
##The meshes to use in trials.
@export var Meshes : Array[String]
##How many times each individual mesh should appear.
@export var MeshOccur : int
##The possible positions items can appear from.
@export var Positions : Array[int]
##How many times each individual item appears.
@export var PositionOccur : int
##The possible rotations items can appear in.
@export var Rotations : Array[String]
##How many times each individual rotation appears.
@export var RotationOccur : int
