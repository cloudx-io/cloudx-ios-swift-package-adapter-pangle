@import CloudXPangleAdapter;
@import CloudXPangleAdapterPackage;
@import XCTest;

@interface CloudXPangleAdapterObjCTests : XCTestCase
@end

@implementation CloudXPangleAdapterObjCTests

- (void)testFrameworkIsLinked {
    XCTAssertEqualObjects(CLXPangleAdapterVersion, @"8.5.0.5.0");
    XCTAssertNotNil(NSClassFromString(@"CLXPangleInitializer"));
}

@end
