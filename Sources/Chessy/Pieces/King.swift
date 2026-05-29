import Foundation

public struct King {
	let creationColor: Color
	let creationPosition: Position
}

extension King: Piece {
	public var position: Position {
		self.creationPosition
	}

	public var color: Color {
		self.creationColor
	}

	public var identifier: Character {
		colorLetter(char: "k", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
