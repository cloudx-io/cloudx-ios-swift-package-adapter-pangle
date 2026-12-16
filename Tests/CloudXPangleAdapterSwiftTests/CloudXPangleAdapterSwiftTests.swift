import CloudXPangleAdapter
import CloudXPangleAdapterPackage
import XCTest

final class CloudXPangleAdapterSwiftTests: XCTestCase {
    func testFrameworkIsLinked() {
        XCTAssertEqual(CLXPangleAdapterVersion, "8.1.0.6.0")
        XCTAssertNotNil(NSClassFromString("CLXPangleInitializer"))
    }
}
