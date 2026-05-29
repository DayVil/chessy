import Foundation

public struct Knight {
	public let color: Color
	public let position: Position
}

extension Knight: Piece {
	public var identifier: Character {
		colorLetter(char: "n", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
