extends Node2D

@export var pieces = []
@export var piecesscene = preload("res://Pieces.tscn")
@export var p1kingpos: Vector2
@export var p2kingpos: Vector2

const SIZE = 33
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pass # Replace with function body.

func drawboard():
	pass

func setUpBoard():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func draw_cell(x,y):
	pass
