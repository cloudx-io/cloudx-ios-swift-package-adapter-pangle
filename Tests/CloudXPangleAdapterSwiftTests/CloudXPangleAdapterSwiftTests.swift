import CloudXPangleAdapter
import CloudXPangleAdapterPackage
import XCTest

final class CloudXPangleAdapterSwiftTests: XCTestCase {
    func testFrameworkIsLinked() {
        XCTAssertEqual(CLXPangleAdapterVersion, "8.5.0.5.0")
        XCTAssertNotNil(NSClassFromString("CLXPangleInitializer"))
    }
}
