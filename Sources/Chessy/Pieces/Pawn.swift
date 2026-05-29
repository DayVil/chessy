import Foundation

public struct Pawn {
	let creationColor: Color
	let creationPosition: Position
}

extension Pawn: Piece {
	public var position: Position {
		self.creationPosition
	}

	public var color: Color {
		self.creationColor
	}

	public var identifier: Character {
		colorLetter(char: "p", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
