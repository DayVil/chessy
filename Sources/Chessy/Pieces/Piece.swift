public protocol Piece: Positionable {
	var color: Color { get }
	var identifier: Character { get }
	var representation: String { get }

	static var binaryRepresentation: UInt8 { get }
	static var value: Int { get }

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
	let color = chessBoard[pos].color

	let rank = pos.position.rank
	var runningFile = pos.position.file - 1
	while 0 <= runningFile {
		defer { runningFile -= 1 }

		let newPos = Position(rank: rank, file: runningFile)
		let simplePiece = chessBoard[newPos]
		if appendPos(moves: &positions, simplePiece: simplePiece, pos: newPos, myColor: color) {
			break
		}
	}

	runningFile = pos.position.file + 1
	while runningFile < Position.bound {
		defer { runningFile += 1 }

		let newPos = Position(rank: rank, file: runningFile)
		let simplePiece = chessBoard[newPos]
		if appendPos(moves: &positions, simplePiece: simplePiece, pos: newPos, myColor: color) {
			break
		}
	}

	positions.sort(by: { p1, p2 in p1.file < p2.file })
	return positions
}

func castVertical<T: Positionable>(from pos: T, chessBoard: ChessBoard) -> [Position] {
	var positions: [Position] = .init()
	let color = chessBoard[pos].color

	let file = pos.position.file
	var runningRank = pos.position.rank - 1
	while 0 <= runningRank {
		defer { runningRank -= 1 }

		let newPos = Position(rank: runningRank, file: file)
		let simplePiece = chessBoard[newPos]
		if appendPos(moves: &positions, simplePiece: simplePiece, pos: newPos, myColor: color) {
			break
		}
	}

	runningRank = pos.position.rank + 1
	while runningRank < Position.bound {
		defer { runningRank += 1 }

		let newPos = Position(rank: runningRank, file: file)
		let simplePiece = chessBoard[newPos]
		if appendPos(moves: &positions, simplePiece: simplePiece, pos: newPos, myColor: color) {
			break
		}
	}

	positions.sort(by: { p1, p2 in p1.rank > p2.rank })
	return positions
}

func castDiagonal<T: Positionable>(from pos: T, chessBoard: ChessBoard) -> [Position] {
	let color = chessBoard[pos].color

	// left-top to right-bottom
	var positionsLR: [Position] = .init()
	var runningRank = pos.position.rank + 1
	var runningFile = pos.position.file - 1
	while runningFile < Position.bound && runningFile >= 0 {
		defer {
			runningFile -= 1
			runningRank += 1
		}

		let pos = Position(rank: runningRank, file: runningFile)
		let simplePiece = chessBoard[pos]
		if appendPos(moves: &positionsLR, simplePiece: simplePiece, pos: pos, myColor: color) {
			break
		}
	}

	runningRank = pos.position.rank - 1
	runningFile = pos.position.file + 1
	while 0 <= runningFile && runningFile < Position.bound {
		defer {
			runningFile += 1
			runningRank -= 1
		}

		let pos = Position(rank: runningRank, file: runningFile)
		let simplePiece = chessBoard[pos]
		if appendPos(moves: &positionsLR, simplePiece: simplePiece, pos: pos, myColor: color) {
			break
		}
	}
	positionsLR.sort(by: { p1, p2 in p1.file < p2.file })

	// left-bottom to right-top
	var positionsBT: [Position] = .init()
	runningRank = pos.position.rank - 1
	runningFile = pos.position.file - 1
	while 0 <= runningRank && 0 <= runningFile {
		defer {
			runningFile -= 1
			runningRank -= 1
		}

		let pos = Position(rank: runningRank, file: runningFile)
		let simplePiece = chessBoard[pos]
		if appendPos(moves: &positionsBT, simplePiece: simplePiece, pos: pos, myColor: color) {
			break
		}
	}

	runningRank = pos.position.rank + 1
	runningFile = pos.position.file + 1
	while runningRank < Position.bound && runningFile < Position.bound {
		defer {
			runningFile += 1
			runningRank += 1
		}

		let pos = Position(rank: runningRank, file: runningFile)
		let simplePiece = chessBoard[pos]
		if appendPos(moves: &positionsBT, simplePiece: simplePiece, pos: pos, myColor: color) {
			break
		}
	}
	positionsBT.sort(by: { p1, p2 in p1.rank > p2.rank })

	let positions = positionsLR + positionsBT
	return positions
}

func appendPos(
	moves: inout [Position], simplePiece: SimplePiece, pos: Position, myColor: Color?
) -> Bool {
	let piece = simplePiece.asPiece(pos)
	guard let pieceColor = piece?.color else {
		moves.append(pos)
		return false
	}

	if let lookedColor = myColor {
		if lookedColor != pieceColor {
			moves.append(pos)
		}
		return true
	}

	return false
}
