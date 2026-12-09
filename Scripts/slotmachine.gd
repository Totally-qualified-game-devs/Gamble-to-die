extends Node3D
var Dial_level:int= 1

var common:float 
var uncommon:float 
var rare:float 
var ledgendary:float 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _physics_process(delta: float) -> void:
	pass

	if Dial_level == 1:
		print("Level 1")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		ledgendary = 4.0
	elif Dial_level == 2:
		print("Level 2")
	elif Dial_level == 3:
		print("Level 3")
	elif Dial_level == 4:
		print("Level 4")
	elif Dial_level == 5:
		print("Level 5")
	elif Dial_level == 6:
		print("Level 6")
	elif Dial_level == 7:
		print("Level 7")
	elif Dial_level == 8:
		print("Level 8")
	elif Dial_level == 9:
		print("Level 9")
	elif Dial_level == 10:
		print("Level 10")
	elif Dial_level == 11:
		print("Level 11")
