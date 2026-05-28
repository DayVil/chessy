import Foundation

public struct Knight {
	let creationColor: Color
}

extension Knight: Piece {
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
