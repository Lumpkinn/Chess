extends Node2D

#make an array of all of the types, and then iterate through them while you call the create piece function
#!!!!MAKE SURE TO SWAP THE KING AND QUEEN ON BLACK!!!
var pieceOrder = [Global.PIECES.ROOK, Global.PIECES.KNIGHT, Global.PIECES.BISHOP, Global.PIECES.QUEEN ,Global.PIECES.KING, Global.PIECES.BISHOP ,Global.PIECES.KNIGHT, Global.PIECES.ROOK]

#TODO: get the rest of the positions, and organize everything
var PiecePosition = [Vector2(0,0)]

func _ready() -> void:
	#Initializing all of the pieces, putting them in the correct positon
	for i in range(8):
		createPiece(pieceOrder[i],PiecePosition[i])

	for num in range (8):
		#Make sure that the pawns are on the next rank
		createPiece(Global.PIECES.PAWN, PiecePosition[num] )

	#Organizing for black pieces.
	pieceOrder[3] = pieceOrder[4]
	pieceOrder[4] = Global.PIECES.QUEEN
	#Adding in pieces again
	for i in range(8):
		createPiece(pieceOrder[i],PiecePosition[i])
	for num in range (8):
		#Make sure that the pawns are on the next rank
		createPiece(Global.PIECES.PAWN, PiecePosition[num] )
	


#Add a new piece to the board
func createPiece(type: Global.PIECES, piecePos: Vector2):
	var piece = "res://Scripts/pawn.gd"
	var instance = piece.instantiate()
	add_child(instance)
	instance.setPieceType(type)
	instance.postion = piecePos
	print(type)
