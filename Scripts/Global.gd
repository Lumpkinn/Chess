extends Node

var SELECTED

var BackendRepresentation


#Person vs. person, person vs. engine, and engine vs engine.
enum PLAYERS {PVP, PVE, EVE}

#Players, and what color they'll be playing
enum PLAYERCOLOR {WHITE, BLACK}

#For each piece
enum PIECES {PAWN, KNIGHT, BISHOP, ROOK, KING, QUEEN}

#States that the game can be in
enum GAMESTATE {WHITE_WIN, BLACK_WIN, STALEMATE, DRAW}
