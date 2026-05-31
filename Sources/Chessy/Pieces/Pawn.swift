import Foundation

public struct Pawn {
	public let color: Color
	public let position: Position
}

extension Pawn: Piece {
	public var representation: String {
		switch self.color {
		case .black: "♙"
		case .white: "♟"
		}
	}

	public var value: Int {
		1
	}

	public var identifier: Character {
		colorLetter(char: "p", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		return []
	}
}
