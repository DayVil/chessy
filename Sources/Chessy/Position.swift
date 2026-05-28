import Foundation

public enum PositionError: Error {
	case wrongAlgebraicNotation(reason: String)
}

public struct Position {
	let rank: Int8  // 1 ... 8
	let file: Int8  // a ... h

	static let validFileRange = (UnicodeScalar("a").value...UnicodeScalar("h").value)
		.compactMap { UnicodeScalar($0) }
		.map { Character($0) }
	static let validRankRange = (1...8).map { $0 }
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

		self.file = Int8(fileIndex)
		self.rank = Int8(rankC - 1)
	}

	public var algebraicNotation: String {
		let aRank = Int(self.rank) + 1
		let aFile = Self.validFileRange[Int(self.file)]

		let notation = "\(aFile)\(aRank)"
		assert(notation.count == 2)
		return notation
	}
}

extension Position: Equatable, Sendable {}
