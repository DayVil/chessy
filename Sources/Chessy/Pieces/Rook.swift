import Foundation

public struct Rook {
	public let color: Color
	public let position: Position
}

extension Rook: Piece {
	public var identifier: Character {
		return colorLetter(char: "r", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
