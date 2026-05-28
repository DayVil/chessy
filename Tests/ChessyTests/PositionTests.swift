import Testing

@testable import Chessy

@Suite struct PositionTesting {
	static let args = [
		("a1", Position(rank: 0, file: 0)),
		("b3", Position(rank: 2, file: 1)),
		("h8", Position(rank: 7, file: 7)),
		("d5", Position(rank: 4, file: 3)),
	]

	@Test(arguments: args) func algebraNotation(args: (String, Position)) async throws {
		let pos = args.1
		let positionCreated = try Position(algebraicNotation: args.0)
		#expect(pos == positionCreated)
	}

	@Test(arguments: args)
	func positionToAlgebra(args: (String, Position)) async throws {
		let notation = args.1.algebraicNotation
		#expect(args.0 == notation)
	}
}
