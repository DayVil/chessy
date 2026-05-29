import Foundation

public struct Square {
	let position: Position
	var piece: (any Piece)?
}

public enum ChessBoardError: Error {
	case notExactAmountOfRanks
	case wrongNumberOfSquares
	case rankWrongAmountOfChars(comment: String)
}

public struct ChessBoard {
	var board: [Square]
}

extension ChessBoard {
	static func defaultBoard() -> Self {
		let board = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
		return try! Self.parseFEN(board)
	}

	static func parseFEN(_ board: String) throws -> Self {
		let ranks = board.split(separator: "/")
		if ranks.count != 8 {
			throw ChessBoardError.notExactAmountOfRanks
		}

		var initPos = Position(rank: 7, file: 0)
		let squares = try ranks.map { rankSquares in
			if rankSquares.count <= 0 || rankSquares.count > 8 {
				throw ChessBoardError.rankWrongAmountOfChars(comment: "'\(rankSquares)'")
			}

			var squares: [Square] = .init()
			for graphen in rankSquares {
				if let number = graphen.wholeNumberValue {
					for _ in 0..<number {
						squares.append(Square(position: initPos))
						initPos = initPos.advance()
					}
				} else {
					let piece = try createPiece(char: graphen, position: initPos)
					squares.append(Square(position: initPos, piece: piece))
					initPos = initPos.advance()
				}
			}
			return squares
		}.flatMap { $0 }

		if squares.count != 64 {
			throw ChessBoardError.wrongNumberOfSquares
		}
		return Self(board: squares)
	}

	public func fetchFromPos<T: Positionable>(pos: T) -> Square {
		let square = self.board.first(where: { square in square.position == pos.position })
		assert(square != nil)
		return square!
	}
}

extension ChessBoard: CustomStringConvertible {
	public var description: String {
		let pieceSymbol: (Square) -> String = { square in
			guard let piece = square.piece else { return "·" }
			switch (piece, piece.color) {
			case (is Rook, .white): return "♜"
			case (is Knight, .white): return "♞"
			case (is Bishop, .white): return "♝"
			case (is Queen, .white): return "♛"
			case (is King, .white): return "♚"
			case (is Pawn, .white): return "♟"
			case (is Rook, .black): return "♖"
			case (is Knight, .black): return "♘"
			case (is Bishop, .black): return "♗"
			case (is Queen, .black): return "♕"
			case (is King, .black): return "♔"
			case (is Pawn, .black): return "♙"
			default: return "?"
			}
		}

		var lines: [String] = ["  a b c d e f g h"]
		for rank in stride(from: 7, through: 0, by: -1) {
			let row =
				board
				.filter { $0.position.rank == rank }
				.sorted { $0.position.file < $1.position.file }
				.map { pieceSymbol($0) }
				.joined(separator: " ")
			lines.append("\(rank + 1) \(row)")
		}
		return lines.joined(separator: "\n")
	}
}
