public struct Rook {
	let creationColor: Color
	let creationPosition: Position
}

extension Rook: Piece {
	public var position: Position {
		self.creationPosition
	}

	public var color: Color { self.creationColor }

	public var identifier: Character {
		return colorLetter(char: "r", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
