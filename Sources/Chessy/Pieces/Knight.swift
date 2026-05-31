import Foundation

public struct Knight {
	public let color: Color
	public let position: Position
}

extension Knight: Piece {
	public var representation: String {
		switch self.color {
		case .black: "♘"
		case .white: "♞"
		}
	}

	public var value: Int {
		3
	}

	public var identifier: Character {
		colorLetter(char: "n", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		return []
	}
}
