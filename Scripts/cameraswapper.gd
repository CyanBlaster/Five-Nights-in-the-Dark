extends Node

@onready var luz = get_node("DirectionalLight2D")

var freddypattern = 1

var cameraValue = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cameraValue = 1;
	
	
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#print(GlobalTime.clock)
	if(luz.energy <= 0.9):
		luz.energy += 0.02
	if(cameraValue == 1):
		$Camera6.visible = false;
		$Camera5.visible = false;
		$Camera4.visible = false;
		$Camera3.visible = false;
		$Camera2.visible = false;
		$Camera5F.visible = false;
		$Camera2F.visible = false;
		if(GlobalTime.freddypattern == 1):
			$Camera1.visible = false;
			$Camera1F.visible = true;
		else:
			$Camera1.visible = true;
			$Camera1F.visible = false;
	elif(cameraValue == 2):
		$Camera6.visible = false;
		$Camera5.visible = false;
		$Camera4.visible = false;
		$Camera3.visible = false;
		$Camera1.visible = false;
		$Camera5F.visible = false;
		$Camera1F.visible = false;
		if(GlobalTime.freddypattern == 2):
			$Camera2.visible = false;
			$Camera2F.visible = true;
		else:
			$Camera2.visible = true;
			$Camera2F.visible = false;
	
	elif(cameraValue == 3):
		$Camera6.visible = false;
		$Camera5.visible = false;
		$Camera4.visible = false;
		$Camera3.visible = true;
		$Camera2.visible = false;
		$Camera1.visible = false;
		$Camera5F.visible = false;
		$Camera2F.visible = false;
		$Camera1F.visible = false;
	elif(cameraValue == 4):
		$Camera6.visible = false;
		$Camera5.visible = false;
		$Camera4.visible = true;
		$Camera3.visible = false;
		$Camera2.visible = false;
		$Camera1.visible = false;
		$Camera5F.visible = false;
		$Camera2F.visible = false;
		$Camera1F.visible = false;
	elif(cameraValue == 5):
		$Camera6.visible = false;
		$Camera5.visible = false;
		$Camera4.visible = false;
		$Camera3.visible = false;
		$Camera2.visible = false;
		$Camera1.visible = false;
		$Camera2F.visible = false;
		$Camera1F.visible = false;
		if(GlobalTime.freddypattern == 3):
			$Camera5.visible = false;
			$Camera5F.visible = true;
		else:
			$Camera5.visible = true;
			$Camera5F.visible = false;
	elif(cameraValue == 6):
		$Camera6.visible = true;
		$Camera5.visible = false;
		$Camera4.visible = false;
		$Camera3.visible = false;
		$Camera2.visible = false;
		$Camera1.visible = false;
		$Camera5F.visible = false;
		$Camera2F.visible = false;
		$Camera1F.visible = false;
	
	
	if Input.is_key_pressed(KEY_1):
		cameraValue = 1
		
			
	if Input.is_key_pressed(KEY_2):
		cameraValue = 2
		
	if Input.is_key_pressed(KEY_3):
		cameraValue = 3
	if Input.is_key_pressed(KEY_4):
		cameraValue = 4
	if Input.is_key_pressed(KEY_5):
		cameraValue = 5
	if Input.is_key_pressed(KEY_6):
		cameraValue = 6

	


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_scene.tscn")
	



func _on_light_pressed() -> void:
	luz.energy = 0.0 
