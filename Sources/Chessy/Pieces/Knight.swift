import Foundation

public struct Knight {
	let creationColor: Color
	let creationPosition: Position
}

extension Knight: Piece {
	public var position: Position {
		self.creationPosition
	}

	public var color: Color {
		self.creationColor
	}

	public var identifier: Character {
		colorLetter(char: "n", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
