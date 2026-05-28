import Foundation

public struct Pawn {
	let creationColor: Color
}

extension Pawn: Piece {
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
