import Foundation

public struct Bishop {
	let creationColor: Color
}

extension Bishop: Piece {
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
