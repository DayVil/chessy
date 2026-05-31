import Testing

@testable import Chessy

@Suite struct PieceTesting {
	let boardState = "r1bk3r/p2pBpNp/n4n2/1p1NP2P/6P1/3P4/P1P1K3/q5b1"

	@Test func castingHorizontalLineTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let kingPos = try Position(algebraicNotation: "d8")
		let kingSquare = board[kingPos].asPiece(kingPos)
		let kingPiece = try #require(kingSquare)
		#expect(kingPiece.identifier == "k")

		let validMovesFromPos = try Position.generateMultiple("e8", "f8", "g8")
		let horizontalMoves = castHorizontal(from: kingPiece, chessBoard: board)
		#expect(Set(horizontalMoves) == Set(validMovesFromPos))

		let knightPos = try Position(algebraicNotation: "d5")
		let knightSquare = board[knightPos].asPiece(knightPos)
		let knightPiece = try #require(knightSquare)
		#expect(knightPiece.identifier == "N")

		let validKnightMoves = try Position.generateMultiple("b5", "c5")
		let projectedKnightHorizontalMoves = castHorizontal(
			from: knightPiece, chessBoard: board)
		#expect(Set(validKnightMoves) == Set(projectedKnightHorizontalMoves))
	}

	@Test func castingVerticalLineTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let bishopPos = try Position(algebraicNotation: "e7")
		let bishopPiece = try #require(board[bishopPos].asPiece(bishopPos))
		#expect(bishopPiece.identifier == "B")
		let validVerticalBishopMoves = try Position.generateMultiple("e8", "e6")
		let projectBishopMoves = castVertical(from: bishopPiece, chessBoard: board)
		#expect(Set(validVerticalBishopMoves) == Set(projectBishopMoves))

		let knightPos = try Position(algebraicNotation: "d5")
		let knightPiece = try #require(board[knightPos].asPiece(knightPos))
		#expect(knightPiece.identifier == "N")
		let validVerticalKnightMoves = try Position.generateMultiple("d7", "d6", "d4")
		let projectKnightMoves = castVertical(from: knightPiece, chessBoard: board)
		#expect(Set(validVerticalKnightMoves) == Set(projectKnightMoves))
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
		let whiteRook = try #require(board[whiteRookPos].asPiece(whiteRookPos))
		#expect(whiteRook.identifier == "R")
		let validRookMoves = Set(try Position.generateMultiple("c8", "c7", "c6", "c4", "c3", "b5"))
		let projectedRookMoves = Set(whiteRook.allowedMoves(board: board))
		#expect(validRookMoves == projectedRookMoves)
	}

	@Test func movesBishopTest() async throws {
		let board = try ChessBoard.parseFEN(boardState)

		let whiteBishopPos = try Position(algebraicNotation: "e7")
		let whiteBishop = try #require(board[whiteBishopPos].asPiece(whiteBishopPos))
		#expect(whiteBishop.identifier == "B")
		let validBishopMoves = Set(try Position.generateMultiple("d8", "f8", "d6", "f6"))
		let projectedBishopMoves = Set(whiteBishop.allowedMoves(board: board))
		#expect(projectedBishopMoves == validBishopMoves)
	}
}
