public struct Pawn {
	public let color: Color
	public let position: Position
}

extension Pawn: Piece {
	public static var binaryRepresentation: UInt8 {
		0b001
	}

	public var representation: String {
		switch self.color {
		case .black: "♙"
		case .white: "♟"
		}
	}

	public static var value: Int {
		1
	}

	public var identifier: Character {
		colorLetter(char: "p", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		return []
	}
}
