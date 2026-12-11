extends CharacterBody3D

var Alert:float = 0

#var Idle:bool = true
#var Alerted:bool = false

enum State { idle, searching, returning }
var current_state: State = State.idle
var caught_player: bool = false

var idle_pos: Vector3

@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
var player:CharacterBody3D =null
var SPEED: float = 4.5

@export var kill_dis: float = 1.0
@export var search_time: float = 5.0
@export var search_area: float = 6.0  

var search_timer: float = 0.0
var point_timer: float = 0.0


func update_target_location(target_location) -> void:
	navigation_agent_3d.set_target_position(target_location)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	idle_pos = global_position
	call_deferred("_snap_idle_pos_")
	
func _snap_idle_pos_() -> void:
	if navigation_agent_3d == null:
		return
	var nav := navigation_agent_3d.get_navigation_map()
	while NavigationServer3D.map_get_iteration_id(nav) == 0 or NavigationServer3D.map_get_regions(nav).is_empty():
		await get_tree().physics_frame
		nav = navigation_agent_3d.get_navigation_map()
	idle_pos = NavigationServer3D.map_get_closest_point(nav, global_position)

func _search_for_player() -> void:
	if player != null and navigation_agent_3d != null:
		update_target_location(player.global_position)


func _check_kill_player() -> void:
	if caught_player or player == null:
		return
	var player_hiding := "is_hiding" in player and bool(player.is_hiding)
	var dist := global_position.distance_to(player.global_position)
	if dist <= kill_dis and not player_hiding:
		caught_player = true
		print("Player killed!")
		get_tree().reload_current_scene() #make sure to load the death screen then restart

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match current_state:
		State.idle:
			if Alert > 100.0:
				_enter_search_state()
		State.searching:
			search_timer -= delta
			point_timer -= delta
				# if player isnt hiding, go to them . or search the room
			var player_hiding := ("is_hiding" in player and bool(player.is_hiding)) if player else false
			if player and not player_hiding:
					update_target_location(player.global_position)
					_check_kill_player()
			if search_timer == 0.0 or search_timer <= 0:
					Alert = 0.0
					current_state = State.returning
					update_target_location(idle_pos)

		State.returning:
			if Alert > 100.0:
				_enter_search_state()
			elif navigation_agent_3d.is_navigation_finished():
				current_state = State.idle

func set_noise_level(amount: float):
	Alert += amount
	if Alert > 100.0 and current_state != State.searching:
		_enter_search_state()
		
func _enter_search_state()-> void:
	current_state = State.searching
	search_timer = search_time
	point_timer = 0.0
	if player:
		update_target_location(player.global_position)
	
func _physics_process(delta) -> void:
	
	var current_location : Vector3 = global_transform.origin
		
	if current_state == State.searching or current_state == State.returning:
		if not navigation_agent_3d.is_navigation_finished():
			var next_location : Vector3 = navigation_agent_3d.get_next_path_position()
			var new_velocity : Vector3 = (next_location - current_location).normalized() * SPEED
			velocity = velocity.move_toward(new_velocity, 0.25)
			if current_location != next_location:
				look_at(next_location)
		else:
			velocity = velocity.move_toward(Vector3.ZERO, 0.25)
	else:
		velocity = velocity.move_toward(Vector3.ZERO, 0.25)
	move_and_slide()




		
func set_alert_status(amount: float) -> void:
	#label.text = "Total: %d" % int(amount)
	print("Alert")
	pass
