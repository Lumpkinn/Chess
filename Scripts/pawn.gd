extends Node2D
@onready var sprite = $Path2D/Sprite2D
@onready var animation = $AnimationPlayer
@onready var pathFollow = $PathFollow2D
const size = Vector2(16*3,16*3)

@export var playercol = Global.PLAYERCOLOR
@export var pos:Vector2
#I need a function that'll handle what type of piece this is
@export var pieceType = Global.PIECES
@export var move:bool
var moveRange: int 
var selected


func _physics_process(delta: float) -> void:
	if selected:
		global_position = get_global_mouse_position().snapped(size) + size/2

#Setter method allowing for the pieces types to be changed, mostly for initializing the board, and for pawn promotion
func setPieceType(type: Global.PIECES)-> void:
	pieceType = type

#Postions will be handled on the board initializer
func setPiece(value: Global.PIECES):
	match value:
		Global.PIECES.PAWN:
			pieceType = Global.PIECES.PAWN
			moveRange = 1
			#set the new sprite
		Global.PIECES.KNIGHT:
			pieceType = Global.PIECES.KNIGHT
			#Set the new sprite
		Global.PIECES.BISHOP:
			pieceType = Global.PIECES.KNIGHT
		Global.PIECES.ROOK:
			pieceType = Global.PIECES.ROOK
		Global.PIECES.QUEEN:
			pieceType = Global.PIECES.QUEEN
		Global.PIECES.KING:
			pieceType = Global.PIECES.KING

#TODO: Handle movement in grid. Make several different ways to handle it there, and then after that, check the piece type, and use the corresponding movement

#handles piece selection



func _on_area_2d_area_exited(area: Area2D) -> void:
	print("exit")
	animation.play("Idle")



func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	print("select")
	if Input.is_action_pressed("ui_accept"):
		print("input")
	if Input.is_action_pressed("Move"):
		if Input.is_action_just_released("Move"):
			return
		print(str(self.pieceType) + "selected")
		Global.SELECTED = self
		selected = true
		animation.play("selected")
		
