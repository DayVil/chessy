public struct Rook {
	let creationColor: Color
}

extension Rook: Piece {
	public var color: Color { self.creationColor }

	public func allowedMoves() -> [Position] {
		return []
	}
}
