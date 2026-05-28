import Testing

@testable import Chessy

@Suite struct ChessyTest {
	@Test func parseBoard() async throws {
		let board = ChessBoard.defaultBoard()
		print(board)

		let boardState = "r1bk3r/p2pBpNp/n4n2/1p1NP2P/6P1/3P4/P1P1K3/q5b1"
		let newBoard = try ChessBoard.parseFEN(boardState)
		print(newBoard)
	}
}
