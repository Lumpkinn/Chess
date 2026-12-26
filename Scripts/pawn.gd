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

var initpos:Vector2

var finalpos:Vector2

func _physics_process(delta: float) -> void:
	if selected:
		global_position = get_global_mouse_position().snapped(size) + size/2

#Setter method allowing for the pieces types to be changed, mostly for initializing the board, and for pawn promotion
func setPieceType(type: Global.PIECES)-> void:
	pieceType = type

func setPieceTeam(type: Global.PLAYERCOLOR) -> void:
	playercol = type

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

#handles piece movement
func legality():
	match pieceType:
		Global.PIECES.PAWN:
			#Pawn movement code
			if abs(initpos.y - finalpos.y) == 1:
				return true
			
			#Capturing
			if abs(initpos.x - finalpos.x) == 1 and initpos.y - finalpos.y == 1:
				return true
				
			return false
		Global.PIECES.KNIGHT:
			print("knight")
			if (abs(initpos.x - finalpos.x) == 1 and abs(initpos.y - finalpos.y) == 2) or (abs(initpos.y - finalpos.y) == 1 and abs(initpos.x - finalpos.x) == 2):
				return true
			return false
		Global.PIECES.BISHOP:
			print("Bishop")
			if (finalpos.x - initpos.x) == (initpos.y - finalpos.y):
				return true
		Global.PIECES.ROOK:
			#Rook movement code
			if (initpos.x == finalpos.x and initpos.y != finalpos.y) or (initpos.y == finalpos.y and initpos.x != finalpos.x):
				return true
			return false
		Global.PIECES.KING: 
			print("King")
			if abs(initpos.y - finalpos.y) == 1 or abs(initpos.x - finalpos.x == 1) or (abs(initpos.x - finalpos.x == 1) and abs(abs(initpos.y - finalpos.y == 1))) :
				return true
		Global.PIECES.QUEEN:
			if (finalpos.x - initpos.x) == (finalpos.y - initpos.y):
				return true
			if ((initpos.x - finalpos.x != 0) && (initpos.y - finalpos.y == 0)) || ((initpos.x - finalpos.x == 0) && (initpos.y - finalpos.y != 0)):
				return true
			print("Queen")
	return false

func _on_area_2d_area_exited(area: Area2D) -> void:
	print("exit")
	animation.play("Idle")

#Indicator for selected pieces. TODO: Place it behind, and mess around with scale
func outline() -> void:
	var outline = $Sprite2D.duplicate()
	outline.scale += Vector2($Sprite2D.scale.x+.00002, $Sprite2D.scale.y+.00002)
	outline.modulate= Color(0,1,.7)
	$Sprite2D.add_child(outline)
	

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
		var initpos = position
		if Input.is_action_pressed("ui_accept"):
			print("input")
		if Input.is_action_pressed("Move"):
			if Input.is_action_just_released("Move"):
				selected = false
				return
			print(str(self.pieceType) + "selected")
			outline()
			Global.SELECTED = self
			selected = true
			animation.play("selected")
		var finalpos = position
			
