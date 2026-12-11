extends Area3D

var _player_in: Node = null


func _ready() -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		_player_in = body
		if body.has_method("set_hiding_spot"):
			body.set_hiding_spot(self)

func _on_body_exited(body: Node3D) -> void:
	if body == _player_in:
		if "is_hiding" in body and body.is_hiding and body.has_method("set_hiding"):
			body.set_hiding(false)
		if body.has_method("set_hiding_spot"):
			body.set_hiding_spot(null)
		_player_in = null
