import Testing

@testable import Chessy

@Suite struct ChessyTest {
	@Test func parseBoard() async throws {
		let board = ChessBoard.defaultBoard()
		let shouldBoard = """
			  a b c d e f g h
			8 ♖ ♘ ♗ ♕ ♔ ♗ ♘ ♖
			7 ♙ ♙ ♙ ♙ ♙ ♙ ♙ ♙
			6 · · · · · · · ·
			5 · · · · · · · ·
			4 · · · · · · · ·
			3 · · · · · · · ·
			2 ♟ ♟ ♟ ♟ ♟ ♟ ♟ ♟
			1 ♜ ♞ ♝ ♛ ♚ ♝ ♞ ♜
			"""
		print(board)
		#expect(board.description == shouldBoard)

		let boardState = "r1bk3r/p2pBpNp/n4n2/1p1NP2P/6P1/3P4/P1P1K3/q5b1"
		let newBoard = try ChessBoard.parseFEN(boardState)
		let shouldBoardState = """
			  a b c d e f g h
			8 ♖ · ♗ ♔ · · · ♖
			7 ♙ · · ♙ ♝ ♙ ♞ ♙
			6 ♘ · · · · ♘ · ·
			5 · ♙ · ♞ ♟ · · ♟
			4 · · · · · · ♟ ·
			3 · · · ♟ · · · ·
			2 ♟ · ♟ · ♚ · · ·
			1 ♕ · · · · · ♗ ·
			"""
		#expect(newBoard.description == shouldBoardState)
		print(newBoard)
	}
}
