extends Node3D
var Dial_level:int= 1
var wheel_count:int = 3


var common:float 
var uncommon:float 
var rare:float 
var legendary:float 
var mythic:float

var Money:float = 50
var Cash:float = 100

var common_items: Array= ["Money", "Cash"]
var uncommon_items: Array= ["Money", "Cash",str("Magic 8 ball")]
var rare_items: Array= ["Money", "Cash",str("John GODOT"),str("Jame gam guy")]
var ledgendary_items: Array= ["Money", "Cash",str("Diamonds"),str("Techno's crown"),str("MrBeast")]
var mythic_items: Array= [str("pirate token")]

var icon_num:int
var length:int

@onready var Spin_Sound: AudioStreamPlayer3D = $Spin_Sound
var is_rolling: bool = false

@onready var screen_viewport: SubViewport = $ScreenViewport
@onready var screen_mesh: MeshInstance3D = $Screen
@onready var wheel_rects: Array[TextureRect] = [
	$ScreenViewport/Control/Wheel1,
	$ScreenViewport/Control/Wheel2,
	$ScreenViewport/Control/Wheel3
]
@export var item_icons: Dictionary = {
	"Money": preload("res://Assets/Images/Icons/Money.png"),
	"Cash": preload("res://Assets/Images/Icons/Cash.png"),
	"Magic 8 ball": preload("res://Assets/Images/Icons/8 ball.png"),
	"John GODOT": preload("res://Assets/Images/Icons/Godot.png"),
	"Jame gam guy": preload("res://Assets/Images/Icons/JameGam.png"),
	"Diamonds": preload("res://Assets/Images/Icons/diamond (1).png"),
	"Techno's crown": preload("res://Assets/Images/Icons/Crowns.png"),
	"MrBeast": preload("res://Assets/Images/Icons/Mrbeast.png"),
	"pirate token": preload("res://Assets/Images/Icons/PirateToken.png"),}
	
var player_total_earnings:float = 0.0
signal earnings_changed(new_total: float)

signal noise_level(noise_total: float)
var noise:float=0.0
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if screen_mesh and screen_viewport:
		var mat := screen_mesh.material_override as StandardMaterial3D
		if mat == null:
			mat = StandardMaterial3D.new()
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			screen_mesh.material_override = mat
		mat.albedo_texture = screen_viewport.get_texture()
	randomize()
	set_dial_value(Dial_level)
	
	for i in range(wheel_rects.size()):
		_apply_icon(i, "Money")
		
	var camera = get_tree().get_first_node_in_group("player_camera")
	if camera:
		earnings_changed.connect(camera.set_earnings_text)
	earnings_changed.emit(player_total_earnings)
	
	

	var monster = get_tree().get_first_node_in_group("Monster")
	if monster:
		noise_level.connect(monster.set_noise_level)

	
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		spin_wheels()
	elif event.is_action_pressed("Dial_Up"):
		set_dial_value(Dial_level + 1)
	elif event.is_action_pressed("Dial_Down"):
		set_dial_value(Dial_level - 1)


func set_dial_value(level:int)-> void:
	Dial_level = clampi(level,1,11)
	
	if Dial_level == 1:
		print("Level 1")
							# set rarity odds
		common = 59.9
		uncommon = 30.0
		rare = 9.3
		legendary = 0.7
		mythic = 0.1
		
							#Set money value
		Money = 50
		Cash = 100
		
		noise = 1
		
	elif Dial_level == 2:
		print("Level 2")
							# set rarity odds
		common = 58.0
		uncommon = 30.0
		rare = 15.0
		legendary = 1.7
		mythic = 0.2
							#Set money value
		Money = 55
		Cash = 110
		
		noise = 2
		
	elif Dial_level == 3:
		print("Level 3")
							# set rarity odds
		common = 53.0
		uncommon = 28.0
		rare = 17.0
		legendary = 2.0
		mythic = 0.3
							#Set money value
		Money = 60
		Cash = 120
		
		noise = 3
		
	elif Dial_level == 4:
		print("Level 4")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.4
							#Set money value
		Money = 80
		Cash = 150
		
		noise = 4
		
	elif Dial_level == 5:
		print("Level 5")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.5
							#Set money value
		Money = 200
		Cash = 250
		
		noise = 5
		
	elif Dial_level == 6:
		print("Level 6")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.6
							#Set money value
		Money = 220
		Cash = 280
		
		noise = 6
		
	elif Dial_level == 7:
		print("Level 7")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.7
							#Set money value
		Money = 250
		Cash = 300
		
		noise = 7
		
	elif Dial_level == 8:
		print("Level 8")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.8
							#Set money value
		Money = 300
		Cash = 350
		
		noise = 8
	
	elif Dial_level == 9:
		print("Level 9")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 0.9
							#Set money value
		Money = 350
		Cash = 400
		
		noise = 9
		
	elif Dial_level == 10:
		print("Level 10")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		mythic = 1.0
							#Set money value
		Money = 500
		Cash = 600
		
		noise = 10
		
	elif Dial_level == 11:
		print("Level 11")
		common = 1.0
		uncommon = 3.0
		rare = 14.0
		legendary = 80.0
		mythic = 1.0
									#Set money value
		Money = 1000
		Cash = 1000
		
		noise = 11
	update_item_arrays()
	
	
func update_item_arrays() -> void:
	common_items = ["Money", "Cash"]
	uncommon_items = ["Money", "Cash",str("Magic 8 ball")]
	rare_items = ["Money", "Cash",str("John GODOT"),str("Jame gam guy")]
	ledgendary_items = ["Money", "Cash",str("Diamonds"),str("Techno's crown"),str("MrBeast")]
	mythic_items = [str("pirate token")]
	
func _apply_icon(wheel_index: int, item_name: String) -> void:
	if wheel_index < 0 or wheel_index >= wheel_rects.size():
		return
	var rect := wheel_rects[wheel_index]
	if rect == null:
		return
	if item_icons.has(item_name) and item_icons[item_name] is Texture2D:
		rect.texture = item_icons[item_name]
	else:
		rect.texture = null
		
func roll_wheel() -> String:
	var total := common+uncommon+rare+legendary+mythic
	var roll := randf()*total
	
	if roll < common:
		length = len(common_items) -1
		icon_num = randi_range(0,length)
		return str((common_items[icon_num])) #"common"
	roll -= common
	if roll < uncommon:
							#in here i need to pick a random icon from the relevant rarity and display it
		length = len(uncommon_items) -1
		icon_num = randi_range(0,length)
		return str((uncommon_items[icon_num])) #"Uncommon"
	roll -= uncommon
	if roll < rare:
		length = len(rare_items) -1
		icon_num = randi_range(0,length)
		return str((rare_items[icon_num])) #"Rare"
	roll -= rare
	if roll < legendary:
		length = len(ledgendary_items) -1
		icon_num = randi_range(0,length)
		return str((ledgendary_items[icon_num])) #"Ledgendary"

	return str((mythic_items[0])) #"Mythic"

	
	
func spin_wheels()-> void:
	if is_rolling:
		return
	is_rolling = true
	Spin_Sound.play()
	print("SPINNING")
	await get_tree().create_timer(2.0).timeout
	if Spin_Sound:
		Spin_Sound.stop()

	
	var results: Array[String]= []
	for i in range (wheel_count):
		var outcome := roll_wheel()
		_apply_icon(i, outcome)
		results.append(outcome)
		print ("Wheel %d -> %s" % [i + 1, outcome] )
		if outcome == "Cash":
			player_total_earnings += Cash
		elif outcome == "Money":
			player_total_earnings += Money
		elif outcome == "pirate token":
			player_total_earnings += 15000
	
	print("Spin result (Dial %d): %s" % [Dial_level, " | ".join(results)])
	earnings_changed.emit(player_total_earnings)
	noise_level.emit(noise)
	print(player_total_earnings	)


	
	is_rolling = false
