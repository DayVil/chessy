public protocol Positionable {
	var position: Position { get }
}

public enum PositionError: Error {
	case wrongAlgebraicNotation(reason: String)
}

public struct Position {
	let rank: Int  // 1 ... 8
	let file: Int  // a ... h

	static let validFileRange = (UnicodeScalar("a").value...UnicodeScalar("h").value)
		.compactMap { UnicodeScalar($0) }
		.map { Character($0) }
	static let validRankRange = (1...Self.bound).map { $0 }
	static let bound = 8

	public init(rank: Int, file: Int) {
		precondition(
			0 <= rank && rank < Self.bound, "rank \(rank) out of bounds [0, \(Self.bound))")
		precondition(
			0 <= file && file < Self.bound, "file \(file) out of bounds [0, \(Self.bound))")

		self.rank = rank
		self.file = file
	}
}

extension Position {
	public init(algebraicNotation: String) throws {
		let notation = Array(algebraicNotation)
		if notation.count != 2 {
			throw PositionError.wrongAlgebraicNotation(reason: "Exactly two chars must exist")
		}

		let fileC = notation[0]
		guard Self.validFileRange.contains(fileC) else {
			throw PositionError.wrongAlgebraicNotation(reason: "The file must be between a and h")
		}

		guard let rankC = notation[1].wholeNumberValue else {
			throw PositionError.wrongAlgebraicNotation(reason: "'\(notation[1])' is not a digit")
		}
		guard Self.validRankRange.contains(rankC) else {
			throw PositionError.wrongAlgebraicNotation(reason: "The rank must be between 1 and 8")
		}

		guard let fileIndex = Self.validFileRange.firstIndex(of: fileC) else {
			fatalError("This should be unreachable")
		}

		self.file = Int(fileIndex)
		self.rank = Int(rankC - 1)
	}

	static func isValid(rank: Int, file: Int) -> Bool {
		let rankValid = 0 <= rank && Position.bound > rank
		let fileValid = 0 <= file && Position.bound > file
		return rankValid && fileValid
	}

	public static func generateMultiple(_ notations: String...) throws -> [Position] {
		let positions = try notations.map { try Position(algebraicNotation: $0) }
		return positions
	}

	public var algebraicNotation: String {
		let aRank = self.rank + 1
		let aFile = Self.validFileRange[self.file]

		let notation = "\(aFile)\(aRank)"
		assert(notation.count == 2)
		return notation
	}

	public func advance(_ amount: Int = 1) -> Self {
		if amount == 0 {
			return self
		}

		var pos = self
		for _ in 0..<amount {
			guard let next = pos.increment() else { return pos }
			pos = next
		}

		return pos
	}

	func increment() -> Self? {
		if self.file == 7 {
			guard self.rank > 0 else { return nil }
			return Self(rank: self.rank - 1, file: 0)
		}

		return Self(rank: self.rank, file: self.file + 1)
	}
}

extension Position: Equatable, Sendable, Hashable {}
extension Position: Positionable {
	public var position: Self {
		self
	}
}
