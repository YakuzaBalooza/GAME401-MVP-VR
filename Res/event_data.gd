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
@export var NumTrials : int = 20
##Whether to randomize trials or not.
@export var Randomize : bool = false
##The randomization seed to use, if Randomize is true.
@export var RandoSeed : int = 0
##The meshes to use in trials.
@export var Meshes : Array[String] = ["Button", "Bell", "Bottle"]
##The possible rotations items can appear in.
@export var Rotations : Array[String] = ["Forward"]
