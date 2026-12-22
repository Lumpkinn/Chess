extends Node2D

#Bandaid for the cursor, not meant to be permanent
var size := Vector2(8,8)
var cell_size := Vector2(35,35)


#Setget with setcell
var cell :Vector2# = Vector2(0,0) #:#set = set_cell

#signals
signal Validpressed(cell)

signal move(new_cell)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.MouseMode.MOUSE_MODE_CAPTURED
	position = get_viewport().get_mouse_position()


func _physics_process(delta: float) -> void:
		global_position = lerp(global_position , get_global_mouse_position(), 16.5*delta)
	

func _draw() -> void:
	draw_rect(Rect2(-cell_size /2, cell_size), Color.ROYAL_BLUE, false, 2.0)
