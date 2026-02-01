extends Node2D

var clock = 0
var freddypattern = 1
var timer = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	clock += delta
	timer -= delta;
	if(timer <= 0):
		freddypattern += 1
		timer = 10
		
