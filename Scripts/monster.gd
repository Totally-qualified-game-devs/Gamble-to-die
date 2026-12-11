extends CharacterBody3D

var Alert:float = 0

var Idle:bool = true
var Alerted:bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _search_for_player() -> void:
	pass
	#Alert = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Alert > 100:
		Alerted = true
		Idle = false
		_search_for_player()
	else:
		Alerted = false
		Idle = true

func set_noise_level(amount: float):
	Alert += amount
	
		
func set_alert_status(amount: float) -> void:
	#label.text = "Total: %d" % int(amount)
	print("Alert")
	pass
