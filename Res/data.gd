class_name ResData extends Node
#ResData is part of the Data global that holds mesh and rotation info for Items.
#It's stored as a global like this so anything and everything can access it easily.

##The meshes that can appear as items in whack-a-mole.
@export var MeshRes : Dictionary[String, ArrayMesh]

##The rotations that items can appear at.
@export var Rotations : Dictionary[String, Vector3]
