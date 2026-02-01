extends Node


@onready var luz = get_node("DirectionalLight2D")

var doorTimer = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if(GlobalTime.freddypattern == 4 && GlobalTime.timer >= 0):
		if($Door.visible):
			if(doorTimer >= 3):	
				print("confirm")
				$Audio.play()
				GlobalTime.freddypattern = 1
			else:
				doorTimer += delta
	elif(GlobalTime.freddypattern == 4 && GlobalTime.timer < 0):
		print("Game Over")
	
	if(luz.energy <= 1):
		luz.energy += 0.02
	if(GlobalTime.freddypattern == 4):
		$office.visible = false;
		$OfficeF.visible = true;
	else:
		$office.visible = true;
		$OfficeF.visible = false;
	
	
func _on_button_pressed():
	luz.energy = 0.0 



	
	


func _on_cameras_pressed() -> void:
	get_tree().change_scene_to_file("res://cameras.tscn")


func _on_door_button_down() -> void:
	$Door.visible = true


func _on_door_button_up() -> void:
	$Door.visible = false
