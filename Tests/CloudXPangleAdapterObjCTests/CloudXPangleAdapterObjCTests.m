@import CloudXPangleAdapter;
@import CloudXPangleAdapterPackage;
@import XCTest;

@interface CloudXPangleAdapterObjCTests : XCTestCase
@end

@implementation CloudXPangleAdapterObjCTests

- (void)testFrameworkIsLinked {
    XCTAssertEqualObjects(CLXPangleAdapterVersion, @"8.1.0.6.0");
    XCTAssertNotNil(NSClassFromString(@"CLXPangleInitializer"));
}

@end
