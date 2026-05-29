public protocol Piece: Positionable {
	var color: Color { get }
	var identifier: Character { get }
	var value: Int { get }

	func allowedMoves(board: ChessBoard) -> [Position]
}

public enum Color {
	case white, black
}

public enum PieceError: Error {
	case UnknownPiece
}

// Rook, Knight, Bishop, Queen, King, Pawn
func createPiece<T: Positionable>(char: Character, position: T) throws -> any Piece {
	let pos = position.position
	let color: Color = char.isUppercase ? .white : .black
	let piece: any Piece =
		switch char.lowercased() {
		case "r":
			Rook(color: color, position: pos)
		case "n":
			Knight(color: color, position: pos)
		case "b":
			Bishop(color: color, position: pos)
		case "q":
			Queen(color: color, position: pos)
		case "k":
			King(color: color, position: pos)
		case "p":
			Pawn(color: color, position: pos)
		default:
			throw PieceError.UnknownPiece
		}

	return piece
}

func colorLetter(char: String, color: Color) -> Character {
	let char =
		switch color {
		case .black:
			char.lowercased()
		case .white:
			char.uppercased()
		}

	return Character(char)
}

func castHorizontal<T: Positionable>(from pos: T, chessBoard: ChessBoard) -> [Position] {
	var positions: [Position] = .init()
	let color = chessBoard.fetchFromPos(pos: pos).piece?.color

	let rank = pos.position.rank
	var runningFile = pos.position.file - 1
	while 0 <= runningFile {
		defer { runningFile -= 1 }

		let newPos = Position(rank: rank, file: runningFile)
		let square = chessBoard.fetchFromPos(pos: newPos)
		if appendPos(moves: &positions, square: square, myColor: color) {
			break
		}
	}

	runningFile = pos.position.file + 1
	while runningFile < Position.bound {
		defer { runningFile += 1 }

		let newPos = Position(rank: rank, file: runningFile)
		let square = chessBoard.fetchFromPos(pos: newPos)
		if appendPos(moves: &positions, square: square, myColor: color) {
			break
		}
	}

	positions.sort(by: { p1, p2 in p1.file < p2.file })
	return positions
}

func castVertical<T: Positionable>(from pos: T, chessBoard: ChessBoard) -> [Position] {
	var positions: [Position] = .init()
	let color = chessBoard.fetchFromPos(pos: pos).piece?.color

	let file = pos.position.file
	var runningRank = pos.position.rank - 1
	while 0 <= runningRank {
		defer { runningRank -= 1 }

		let newPos = Position(rank: runningRank, file: file)
		let square = chessBoard.fetchFromPos(pos: newPos)
		if appendPos(moves: &positions, square: square, myColor: color) {
			break
		}
	}

	runningRank = pos.position.rank + 1
	while runningRank < Position.bound {
		defer { runningRank += 1 }

		let newPos = Position(rank: runningRank, file: file)
		let square = chessBoard.fetchFromPos(pos: newPos)
		if appendPos(moves: &positions, square: square, myColor: color) {
			break
		}
	}

	positions.sort(by: { p1, p2 in p1.rank > p2.rank })
	return positions
}

func appendPos(moves: inout [Position], square: Square, myColor: Color?) -> Bool {
	let newPos = square.position
	guard let squareColor = square.piece?.color else {
		moves.append(newPos)
		return false
	}

	if let lookedColor = myColor {
		if lookedColor != squareColor {
			moves.append(newPos)
		}
		return true
	}

	return false
}
