public struct Rook {
	let creationColor: Color
}

extension Rook: Piece {
	public var color: Color { self.creationColor }

	public var identifier: Character {
		return colorLetter(char: "r", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
