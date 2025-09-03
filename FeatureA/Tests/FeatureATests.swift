import Testing
@testable import FeatureA

@MainActor
@Suite struct FeatureATests {
    @Test("Example test")
    func testExample() throws {
        featureA()
    }
}
