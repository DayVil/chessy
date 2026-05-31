import Foundation

public enum ChessBoardError: Error {
	case notExactAmountOfRanks
	case wrongNumberOfSquares
	case rankWrongAmountOfChars(comment: String)
}

public struct ChessBoard {
	var board: [SimplePiece]

	static let BOARD_SIZE = Position.bound * Position.bound
}

extension ChessBoard {
	static func emptyBoard() -> Self {
		let board: [SimplePiece] = Array(repeating: 0, count: Self.BOARD_SIZE)
		return ChessBoard(board: board)
	}

	static func defaultBoard() -> Self {
		let board = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
		return try! Self.parseFEN(board)
	}

	static func calculateIdxFromPos(_ position: some Positionable) -> Int {
		let pos = position.position
		let idx = pos.rank * Position.bound + pos.file
		assert(idx < Self.BOARD_SIZE, "Index out of range: MAX: \(Self.BOARD_SIZE) got \(idx)")
		return idx
	}

	subscript<T: Positionable>(pos: T) -> SimplePiece {
		get {
			let idx = Self.calculateIdxFromPos(pos)
			return board[idx]
		}
		set(simplePosValue) {
			let idx = Self.calculateIdxFromPos(pos)
			self.board[idx] = simplePosValue
		}
	}

	static func parseFEN(_ board: String) throws -> Self {
		let ranks = board.split(separator: "/")
		if ranks.count != 8 {
			throw ChessBoardError.notExactAmountOfRanks
		}
		var board = Self.emptyBoard()

		var initPos = Position(rank: 7, file: 0)
		for rank in ranks {
			if rank.count <= 0 || rank.count > 8 {
				throw ChessBoardError.rankWrongAmountOfChars(comment: "'\(rank)'")
			}

			for graphen in rank {
				if let number = graphen.wholeNumberValue {
					for _ in 0..<number {
						board[initPos] = 0
						initPos = initPos.advance()
					}
				} else {
					let piece = try SimplePiece(char: graphen)
					board[initPos] = piece
					initPos = initPos.advance()
				}
			}
		}
		return board
	}

	public func rank(idx: Int) -> [(SimplePiece, Position)] {
		assert(idx < Position.bound)

		let from = idx * Position.bound
		let to = from + 8
		let simplePieces = self.board[from..<to]

		var runningVar = from
		let pieces = simplePieces.map { simplePiece in
			defer { runningVar += 1 }
			let pos = Position(rank: idx, file: runningVar - from)
			return (simplePiece, pos)
		}
		return pieces
	}
}

extension ChessBoard: CustomStringConvertible {
	public var description: String {
		let pieceSymbol: ((any Piece)?) -> String = { piece in
			guard let piece = piece else { return "·" }
			return piece.representation
		}

		var lines: [String] = ["  a b c d e f g h"]
		for rank in stride(from: 7, through: 0, by: -1) {
			let row =
				self.rank(idx: rank)
				.sorted(by: { $0.1.file < $1.1.file })
				.map {
					let piece = $0.0.asPiece($0.1)
					return pieceSymbol(piece)
				}
				.joined(separator: " ")
			lines.append("\(rank + 1) \(row)")
		}
		return lines.joined(separator: "\n")
	}
}
