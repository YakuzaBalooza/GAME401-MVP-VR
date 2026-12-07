class_name EventData extends Resource
#EventData is the data struct used for game events during experiments.
#It holds an array of ItemEvents for this purpose.
#It also has the variables used in generating those ItemEvents.

##The name given to this resource.
@export var name : String
##The date this resource was made on.
@export var date : String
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
##The possible rotations Items can appear in.
@export var Rotations : Array[String] = ["Forward"]

@export_group("Item Timers")
##Scale of how long Items should take to do their Events.
@export var ItemActScale : float = 1.0
##Time (in seconds) to wait between Board processing Events.
@export var ItemActDelay : float = 2.0
