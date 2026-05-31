// empty:     0
// Pawn:   0001
// Rook:   0010
// Knight: 0011
// Bishop: 0100
// Queen:  0101
// King:   0110
// Color is leading bit meaning 0001 -> black pawn and 1001 white pawn
public typealias SimplePiece = UInt8

extension SimplePiece {
	static let EMPTY: UInt8 = 0
	static let COLOR_MASK: UInt8 = 0b1000
	static let PIECE_MASK: UInt8 = 0b0111

	init(char: Character) throws {
		let color = char.isUppercase ? Self.COLOR_MASK : 0b0
		let simplePiece =
			switch char.lowercased() {
			case "p": Pawn.binaryRepresentation
			case "r": Rook.binaryRepresentation
			case "n": Knight.binaryRepresentation
			case "b": Bishop.binaryRepresentation
			case "q": Queen.binaryRepresentation
			case "k": King.binaryRepresentation
			default: throw SimplePieceError.unknownSymbol
			}

		self = color | simplePiece
	}

	var color: Color? {
		guard self != Self.EMPTY else { return nil }
		return self & Self.COLOR_MASK == Self.COLOR_MASK ? .white : .black
	}

	func asPiece<T: Positionable>(_ pos: T) -> (any Piece)? {
		let position = pos.position
		guard let color: Color = self.color else {
			return nil
		}
		let pieceType = self & Self.PIECE_MASK

		let piece: (any Piece)? =
			switch pieceType {
			case Pawn.binaryRepresentation: Pawn(color: color, position: position)
			case Rook.binaryRepresentation: Rook(color: color, position: position)
			case Knight.binaryRepresentation: Knight(color: color, position: position)
			case Bishop.binaryRepresentation: Bishop(color: color, position: position)
			case Queen.binaryRepresentation: Queen(color: color, position: position)
			case King.binaryRepresentation: King(color: color, position: position)
			case Self.EMPTY: nil
			default: fatalError("This is unreachable")
			}

		return piece
	}
}

enum SimplePieceError: Error {
	case unknownSymbol
}
