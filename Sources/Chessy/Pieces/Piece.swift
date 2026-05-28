public protocol Piece {
	var color: Color { get }
	var identifier: Character { get }

	func allowedMoves() -> [Position]
}

public enum Color {
	case white, black
}

public enum PieceError: Error {
	case UnknownPiece
}

// Rook, Knight, Bishop, Queen, King, Pawn
func createPiece(char: Character) throws -> any Piece {
	let color: Color = char.isUppercase ? .white : .black
	let piece: any Piece =
		switch char.lowercased() {
		case "r":
			Rook(creationColor: color)
		case "n":
			Knight(creationColor: color)
		case "b":
			Bishop(creationColor: color)
		case "q":
			Queen(creationColor: color)
		case "k":
			King(creationColor: color)
		case "p":
			Pawn(creationColor: color)
		default:
			throw PieceError.UnknownPiece
		}

	return piece
}

func colorLetter(char: String, color: Color) -> Character {
	let char =
		switch color {
		case .black:
			char.lowercased()
		case .white:
			char.uppercased()
		}

	return Character(char)
}
