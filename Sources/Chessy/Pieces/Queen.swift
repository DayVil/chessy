import Foundation

public struct Queen {
	public let color: Color
	public let position: Position
}

extension Queen: Piece {
	public var identifier: Character {
		colorLetter(char: "q", color: self.color)
	}

	public func allowedMoves() -> [Position] {
		return []
	}
}
