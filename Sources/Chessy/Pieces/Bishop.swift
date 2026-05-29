import Foundation

public struct Bishop {
	let creationColor: Color
	let creationPosition: Position
}

extension Bishop: Piece {
	public var position: Position {
		self.creationPosition
	}

	public var color: Color {
		self.creationColor
	}

	public var identifier: Character {
		colorLetter(char: "b", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
