import Foundation

public struct Pawn {
	public let color: Color
	public let position: Position
}

extension Pawn: Piece {
	public var identifier: Character {
		colorLetter(char: "p", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
