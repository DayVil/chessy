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

func castHorizontal(from piece: some Piece, chessBoard: ChessBoard) -> [Position] {
	return [(-1, 0), (1, 0)].flatMap { dx, dy in
		let horizontalRay = ray(from: piece, dx: dx, dy: dy)
		let res = scan(along: horizontalRay, on: chessBoard, myColor: piece.color)
		return res
	}
}

func castVertical(from piece: some Piece, chessBoard: ChessBoard) -> [Position] {
	return [(0, 1), (0, -1)].flatMap { dx, dy in
		let verticalRay = ray(from: piece, dx: dx, dy: dy)
		let res = scan(along: verticalRay, on: chessBoard, myColor: piece.color)
		return res
	}
}

func castDiagonal(from piece: some Piece, chessBoard: ChessBoard) -> [Position] {
	return [(-1, 1), (1, -1), (-1, -1), (1, 1)].flatMap { dx, dy in
		let horizontalRay = ray(from: piece, dx: dx, dy: dy)
		let res = scan(along: horizontalRay, on: chessBoard, myColor: piece.color)
		return res
	}
}

enum ScanResult {
	case empty  // square is free, keep scanning
	case capture  // enemy piece, append and stop
	case blocked  // friendly piece, stop without appending
}

func scanSquare(_ pos: Position, on board: ChessBoard, myColor: Color) -> ScanResult {
	guard let piece = board[pos].asPiece(pos) else { return .empty }
	return piece.color == myColor ? .blocked : .capture
}

func scan<S: Sequence<Position>>(
	along positions: S,
	on board: ChessBoard,
	myColor: Color
) -> [Position] {
	var result: [Position] = []
	for pos in positions {
		switch scanSquare(pos, on: board, myColor: myColor) {
		case .empty: result.append(pos)
		case .capture:
			result.append(pos)
			return result
		case .blocked: return result
		}
	}
	return result
}

func ray(from start: some Positionable, dx: Int, dy: Int) -> AnySequence<Position> {
	let start = start.position
	return AnySequence(
		sequence(first: start) { pos in
			let newRank = pos.rank + dy
			let newFile = pos.file + dx
			guard Position.isValid(rank: newRank, file: newFile) else {
				return nil
			}
			let next = Position(rank: newRank, file: newFile)
			return next
		}.dropFirst())
}
