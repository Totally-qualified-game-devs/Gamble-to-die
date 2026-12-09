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

var common_items: Array= [Money,Cash,]
var uncommon_items: Array= [str(Money),str(Cash)]
var rare_items: Array[String]= []
var ledgendary_items: Array[String]= []
var mythic_items: Array[String]= []

var icon_num:int
var length:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	set_dial_value(Dial_level)
	spin_wheels()
	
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
		
	elif Dial_level == 2:
		print("Level 2")
							# set rarity odds
		common = 58.0
		uncommon = 30.0
		rare = 15.0
		legendary = 1.7
		mythic = 0.3
							#Set money value
		Money = 55
		Cash = 110
		
	elif Dial_level == 3:
		print("Level 3")
							# set rarity odds
		common = 53.0
		uncommon = 28.0
		rare = 17.0
		legendary = 2.0
		mythic = 0.4
							#Set money value
		Money = 55
		Cash = 110
		
	elif Dial_level == 4:
		print("Level 4")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 5:
		print("Level 5")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 6:
		print("Level 6")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 7:
		print("Level 7")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 8:
		print("Level 8")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 9:
		print("Level 9")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 10:
		print("Level 10")
		common = 60.0
		uncommon = 30.0
		rare = 10.0
		legendary = 4.0
		
	elif Dial_level == 11:
		print("Level 11")
		common = 1.0
		uncommon = 3.0
		rare = 10.0
		legendary = 80.0
		mythic = 5.0
	update_item_arrays()
	
	
func update_item_arrays() -> void:
	common_items = [Money,Cash]
	uncommon_items = [Money, Cash]
		
func roll_wheel() -> String:
	var total := common+uncommon+rare+legendary+mythic
	var roll := randf()*total
	
	if roll < common:
		return "COMMON"
	roll -= common
	if roll < uncommon:
							#in here i need to pick a random icon from the relevant rarity and display it
		length = len(uncommon_items) -1
		icon_num = randi_range(0,length)
		return str((uncommon_items[icon_num])) #"Uncommon"
	roll -= uncommon
	if roll < rare:
		return "RARE"
	roll -= rare
	if roll < legendary:
		return "LEGENDARY"
	return "MYTHIC"

	
	
func spin_wheels()-> void:
	var results: Array[String]= []
	for i in range (wheel_count):
		var outcome := roll_wheel()
		results.append(outcome)
		print ("Wheel %d -> %s" % [i + 1, outcome] )
	print("Spin result (Dial %d): %s" % [Dial_level, " | ".join(results)])
