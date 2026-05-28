public protocol Piece {
	var color: Color { get }

	func allowedMoves() -> [Position]
}

public enum Color {
	case white, black
}

public enum PieceError: Error {
	case UnknownPiece
}

func createPiece(char: Character) throws -> any Piece {
	switch char {
	case "r":
		Rook(creationColor: .black)
	default:
		throw PieceError.UnknownPiece
	}
}
