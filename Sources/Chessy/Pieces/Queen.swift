import Foundation

public struct Queen {
	let creationColor: Color
	let creationPosition: Position
}

extension Queen: Piece {
	public var position: Position {
		self.creationPosition
	}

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
