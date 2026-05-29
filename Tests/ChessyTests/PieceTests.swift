import Testing

@testable import Chessy

@Suite struct PieceTesting {
	@Test func castingHorizontalLineTest() async throws {
		let boardState = "r1bk3r/p2pBpNp/n4n2/1p1NP2P/6P1/3P4/P1P1K3/q5b1"
		let board = try ChessBoard.parseFEN(boardState)

		let kingPos = try Position(algebraicNotation: "d8")
		let kingSquare = board.fetchFromPos(pos: kingPos)
		let kingPiece = try #require(kingSquare.piece)
		#expect(kingPiece.identifier == "k")

		let validMovesFromPos = try [
			Position(algebraicNotation: "e8"), Position(algebraicNotation: "f8"),
			Position(algebraicNotation: "g8"),
		]
		let horizontalMoves = castHorizontal(from: kingPiece.position, chessBoard: board)
		#expect(horizontalMoves == validMovesFromPos)

		let knightPos = try Position(algebraicNotation: "d5")
		let knightSquare = board.fetchFromPos(pos: knightPos)
		let knightPiece = try #require(knightSquare.piece)
		#expect(knightPiece.identifier == "N")

		let validKnightMoves = try [
			Position(algebraicNotation: "b5"), Position(algebraicNotation: "c5"),
		]
		let projectedKnightHorizontalMoves = castHorizontal(
			from: knightPiece.position, chessBoard: board)
		#expect(validKnightMoves == projectedKnightHorizontalMoves)
	}
}
