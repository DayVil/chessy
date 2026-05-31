public struct Rook {
	public let color: Color
	public let position: Position
}

extension Rook: Piece {
	public static var binaryRepresentation: UInt8 {
		0b010
	}

	public var representation: String {
		switch self.color {
		case .black: "♖"
		case .white: "♜"
		}
	}

	public static var value: Int {
		5
	}

	public var identifier: Character {
		return colorLetter(char: "r", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		let horizontal = castHorizontal(from: self, chessBoard: board)
		let vertical = castVertical(from: self, chessBoard: board)
		let complete = horizontal + vertical
		return complete
	}
}
