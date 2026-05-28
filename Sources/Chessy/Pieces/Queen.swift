import Foundation

public struct Queen {
	let creationColor: Color
}

extension Queen: Piece {
	public var color: Color {
		self.creationColor
	}

	public var identifier: Character {
		colorLetter(char: "q", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
