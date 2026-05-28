import Foundation

public struct King {
	let creationColor: Color
}

extension King: Piece {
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
