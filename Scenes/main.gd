extends Node2D

#make an array of all of the types, and then iterate through them while you call the create piece function
#!!!!MAKE SURE TO SWAP THE KING AND QUEEN ON BLACK!!!
var pieceOrder = [Global.PIECES.ROOK, Global.PIECES.KNIGHT, Global.PIECES.BISHOP, Global.PIECES.QUEEN ,Global.PIECES.KING, Global.PIECES.BISHOP ,Global.PIECES.KNIGHT, Global.PIECES.ROOK]
var row = 167
#TODO: get the rest of the positions, and organize everything
var PiecePosition = [Vector2(-168.0,row), Vector2(-168.0+48,row), Vector2(-168.0+(48*2),row), Vector2(-168.0+(48*3), row), Vector2(-168.0+(48*4),row), Vector2(-168.0 +(48*5),row), Vector2(-168.0 +(48*6), row), Vector2(-168.0 +(48*7), row), Vector2(-168.0+(48*8), row)]

var team = Global.PLAYERCOLOR.WHITE

func _ready() -> void:
	#Initializing all of the pieces, putting them in the correct positon
	for i in range(8):
		createPiece(pieceOrder[i],PiecePosition[i])
	#Pawns
	row = row - 48
	for num in range (8):
		#Make sure that the pawns are on the next rank
		createPiece(Global.PIECES.PAWN, Vector2(-168+(48*num), row))

	#Organizing for black pieces.
	team = Global.PLAYERCOLOR.BLACK
	pieceOrder[3] = pieceOrder[4]
	pieceOrder[4] = Global.PIECES.QUEEN
	row = -215.0 + 48
	#Adding in pieces again
	for i in range(8):
		createPiece(pieceOrder[i],Vector2(-168+48*i, row))
	row = row + 48
	for num in range (8):
		
		#Make sure that the pawns are on the next rank
		createPiece(Global.PIECES.PAWN, Vector2(-168+48*num, row))

#Add a new piece to the board
func createPiece(type: Global.PIECES, piecePos: Vector2):
	var piece = preload("res://Pieces.tscn")
	var instance = piece.instantiate()
	add_child(instance)
	instance.setPieceType(type)
	instance.setPieceTeam(team)
	instance.position = piecePos
	print(type)
