import Foundation

public struct Queen {
	public let color: Color
	public let position: Position
}

extension Queen: Piece {
	public var representation: String {
		switch self.color {
		case .black: "♕"
		case .white: "♛"
		}
	}

	public var value: Int {
		9
	}

	public var identifier: Character {
		colorLetter(char: "q", color: self.color)
	}

	public func allowedMoves(board: ChessBoard) -> [Position] {
		return []
	}
}
