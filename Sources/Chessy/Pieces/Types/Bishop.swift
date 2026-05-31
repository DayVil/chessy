public struct Bishop {
	public let color: Color
	public let position: Position
}

extension Bishop: Piece {
	public static var binaryRepresentation: UInt8 {
		0b100
	}

	public var representation: String {
		switch self.color {
		case .black: "♗"
		case .white: "♝"
		}
	}

	public static var value: Int {
		3
	}

	public var identifier: Character {
		colorLetter(char: "b", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		let moves = castDiagonal(from: self, chessBoard: board)
		return moves
	}
}
