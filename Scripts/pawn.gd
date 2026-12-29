extends Node2D
@onready var animation = $AnimationPlayer
const size = Vector2(16*3,16*3)

@export var playercol = Global.PLAYERCOLOR
@export var pos:Vector2
#I need a function that'll handle what type of piece this is
@export var pieceType = Global.PIECES
@export var move:bool
var selected

var initpos:Vector2
var pseudopos: Vector2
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
			if playercol == Global.PLAYERCOLOR.WHITE:
				print("?")
				$Sprite2D.texture = load("res://Assets/Pawn(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/Pawn(Black).png")
			#set the new sprite
		Global.PIECES.KNIGHT:
			pieceType = Global.PIECES.KNIGHT
			if playercol == Global.PLAYERCOLOR.WHITE:
				$Sprite2D.texture = load("res://Assets/Knight(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/Knight(Black).png")
			#Set the new sprite
		Global.PIECES.BISHOP:
			pieceType = Global.PIECES.BISHOP
			if playercol == Global.PLAYERCOLOR.WHITE:
				$Sprite2D.texture = load("res://Assets/Bishop(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/Bishop(Black).png")
	
		Global.PIECES.ROOK:
			pieceType = Global.PIECES.ROOK
			if playercol == Global.PLAYERCOLOR.WHITE:
				$Sprite2D.texture = load("res://Assets/rook(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/rook(Black).png")
	
		Global.PIECES.QUEEN:
			pieceType = Global.PIECES.QUEEN
			if playercol == Global.PLAYERCOLOR.WHITE:
				$Sprite2D.texture = load("res://Assets/Queen(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/Queen(Black).png")
	
		Global.PIECES.KING:
			pieceType = Global.PIECES.KING
			if playercol == Global.PLAYERCOLOR.WHITE:
				$Sprite2D.texture = load("res://Assets/King(White).png")
			else:
				$Sprite2D.texture = load("res://Assets/King(Black).png")

#TODO: Modulo to get it i
#handles piece movement

func legality() -> bool:
	initpos = position
	match pieceType:
		Global.PIECES.PAWN:
			#Pawn movement code
			print(abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48)))
			print("inital")
			print(initpos)
			print("pseudo")
			print(pseudopos)
			if (abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48)) == 24) and (initpos.x == pseudopos.x):
				return true
			#Capturing
			if abs( (int(initpos.x) % 48) - (int(pseudopos.x) % 48)) == 1 and abs( (int(initpos.y) % 48) - (int(pseudopos.y) % 48) == 1):
				return true
			return false
		Global.PIECES.KNIGHT:
			print("knight")
			if (abs((int(initpos.x) % 48) - (int(pseudopos.x) % 48)) == 1 and abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48)) == 2) or (abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48)) == 1 and abs((int(initpos.x) % 48) - (int(pseudopos.x) % 48)) == 2):
				return true
			return false
		Global.PIECES.BISHOP:
			print("Bishop")
			if ((int(pseudopos.x) % 48) - (int(initpos.x) % 48)) == ((int(initpos.y) % 48) - (int(pseudopos.y) % 48)):
				return true
		Global.PIECES.ROOK:
			#Rook movement code
			if ((int(initpos.x) % 48) == (int(pseudopos.x) % 48) and (int(initpos.y) % 48) != (int(pseudopos.y) % 48)) or ((int(initpos.y) % 48) == (int(pseudopos.y) % 48) and (int(initpos.x) % 48) != (int(pseudopos.x) % 48)):
				return true
			return false
		Global.PIECES.KING: 
			print("King")
			if abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48)) == 1 or abs((int(initpos.x) % 48) - (int(pseudopos.x) % 48) == 1) or (abs((int(initpos.x) % 48) - (int(pseudopos.x) % 48) == 1) and abs(abs((int(initpos.y) % 48) - (int(pseudopos.y) % 48) == 1))) :
				return true
		Global.PIECES.QUEEN:
			if ((int(pseudopos.x) % 48) - (int(initpos.x) % 48)) == ((int(pseudopos.y) % 48) - (int(initpos.y) % 48)):
				return true
			if (((int(initpos.x) % 48) - (int(pseudopos.x) % 48) != 0) && ((int(initpos.y) % 48) - (int(pseudopos.y) % 48) == 0)) || (((int(initpos.x) % 48) - (int(pseudopos.x) % 48) == 0) && ((int(initpos.y) % 48) - (int(pseudopos.y) % 48) != 0)):
				return true
			print("Queen")
	return false

#Indicator for selected pieces. TODO: Place it behind, and mess around with scale
func outline() -> void:
	var outline = $Sprite2D.duplicate()
	outline.scale += Vector2($Sprite2D.scale.x*.26, $Sprite2D.scale.y*.26)
	outline.modulate= Color(0,1,.7)
	$SpriteBg.add_child(outline)
	


#Selecting position will be done by rightclicking

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		print("input")
		print(initpos)
	if Input.is_action_pressed("Move"):
		selected = true
	if Input.is_action_pressed("Lock In"):
		pseudopos = position
		print(legality())
		if (position.x > 216)  or (position.y > -216) and legality():
			var finalpos = position
			print("Locked")
			selected = false
	print(position)
	outline()
	Global.SELECTED = self
	#selected = true
	animation.play("selected")
