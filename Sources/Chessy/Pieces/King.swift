import Foundation

public struct King {
	public let color: Color
	public let position: Position
}

extension King: Piece {
	public var representation: String {
		switch self.color {
		case .black: "♔"
		case .white: "♚"
		}
	}

	public var value: Int {
		Int.max
	}

	public var identifier: Character {
		colorLetter(char: "k", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		return []
	}
}
