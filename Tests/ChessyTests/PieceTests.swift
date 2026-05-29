import Testing

@testable import Chessy

@Suite struct PieceTesting {
	let boardState = "r1bk3r/p2pBpNp/n4n2/1p1NP2P/6P1/3P4/P1P1K3/q5b1"

	@Test func castingHorizontalLineTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let kingPos = try Position(algebraicNotation: "d8")
		let kingSquare = board.fetchFromPos(pos: kingPos)
		let kingPiece = try #require(kingSquare.piece)
		#expect(kingPiece.identifier == "k")

		let validMovesFromPos = try Position.generateMultiple("e8", "f8", "g8")
		let horizontalMoves = castHorizontal(from: kingPiece.position, chessBoard: board)
		#expect(horizontalMoves == validMovesFromPos)

		let knightPos = try Position(algebraicNotation: "d5")
		let knightSquare = board.fetchFromPos(pos: knightPos)
		let knightPiece = try #require(knightSquare.piece)
		#expect(knightPiece.identifier == "N")

		let validKnightMoves = try Position.generateMultiple("b5", "c5")
		let projectedKnightHorizontalMoves = castHorizontal(
			from: knightPiece.position, chessBoard: board)
		#expect(validKnightMoves == projectedKnightHorizontalMoves)
	}

	@Test func castingVerticalLineTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let bishopPos = try Position(algebraicNotation: "e7")
		let bishopPiece = try #require(board.fetchFromPos(pos: bishopPos).piece)
		#expect(bishopPiece.identifier == "B")
		let validVerticalBishopMoves = try Position.generateMultiple("e8", "e6")
		let projectBishopMoves = castVertical(from: bishopPos, chessBoard: board)
		#expect(validVerticalBishopMoves == projectBishopMoves)

		let knightPos = try Position(algebraicNotation: "d5")
		let knightPiece = try #require(board.fetchFromPos(pos: knightPos).piece)
		#expect(knightPiece.identifier == "N")
		let validVerticalKnightMoves = try Position.generateMultiple("d7", "d6", "d4")
		let projectKnightMoves = castVertical(from: knightPos, chessBoard: board)
		#expect(validVerticalKnightMoves == projectKnightMoves)
	}
}

@Suite struct RookTest {
	//   a b c d e f g h
	// 8 ♖ · ♗ ♔ · · · ♖
	// 7 ♙ · · ♙ ♝ ♙ ♞ ♙
	// 6 ♘ · · · · ♘ · ·
	// 5 · ♙ ♜ ♞ ♟ · · ♟
	// 4 · · · · · · ♟ ·
	// 3 · · · ♟ · · · ·
	// 2 ♟ · ♟ · ♚ · · ·
	// 1 ♕ · · · · · ♗ ·
	let boardState = "r1bk3r/p2pBpNp/n4n2/1pRNP2P/6P1/3P4/P1P1K3/q5b1"

	@Test func movesRookTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let whiteRookPos = try Position(algebraicNotation: "c5")
		let whiteRook = try #require(board.fetchFromPos(pos: whiteRookPos).piece)
		#expect(whiteRook.identifier == "R")
		let validRookMoves = Set(try Position.generateMultiple("c8", "c7", "c6", "c4", "c3", "b5"))
		let projectedRookMoves = Set(whiteRook.allowedMoves(board: board))
		#expect(validRookMoves == projectedRookMoves)
	}

	@Test func movesBishopTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let whiteBishopPos = try Position(algebraicNotation: "e7")
		let whiteBishop = try #require(board.fetchFromPos(pos: whiteBishopPos).piece)
		#expect(whiteBishop.identifier == "B")
		let validBishopMoves = Set(try Position.generateMultiple("d8", "f8", "d6", "f6"))
		let projectedBishopMoves = Set(whiteBishop.allowedMoves(board: board))
		#expect(projectedBishopMoves == validBishopMoves)
	}
}
