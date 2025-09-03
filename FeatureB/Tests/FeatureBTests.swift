import Testing
@testable import FeatureB

@Suite struct FeatureBTests {
    @Test("Example test")
    func testExample() throws {
        featureB()
    }
}
