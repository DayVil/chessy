import Foundation

public struct Bishop {
	public let color: Color
	public let position: Position
}

extension Bishop: Piece {
	public var identifier: Character {
		colorLetter(char: "b", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
