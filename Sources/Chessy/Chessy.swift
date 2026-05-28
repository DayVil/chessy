import Foundation

public struct Square {
	let position: Position
	var piece: (any Piece)?
}

public struct ChessBoard {
	var board: InlineArray<64, Square>
}

extension ChessBoard {
	func defaultBoard() -> Self {
		let board = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
		return try! Self.parseFEN(board)
	}

	static func parseFEN(_ board: String) throws -> Self {
		board.split(separator: "/")
	}
}
