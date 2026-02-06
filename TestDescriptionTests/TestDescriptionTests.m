//
//  TestDescriptionTests.m
//  TestDescriptionTests
//
//  Created by Mikhail Pashnyov on 25.10.2019.
//  Copyright © 2019 Mikhail Pashnyov. All rights reserved.
//

#import <XCTest/XCTest.h>
#import "TestDescriptionTests-Swift.h"

@interface TestDescriptionTests : XCTestCase

@property DescriptionFormatter *formatter;

@end

@implementation TestDescriptionTests

- (void)setUp {
    [super setUp];
    self.formatter = [[DescriptionFormatter alloc] init];
}

- (void)tearDown {
    // Put teardown code here. This method is called after the invocation of each test method in the class.
}

- (void)testWeeklyDescription {
    XCTAssertNotNil([self.formatter descriptionOf:@"FREQ=WEEKLY"]);
    XCTAssertEqualObjects([self.formatter descriptionOf:@"FREQ=WEEKLY;"], @"Every week");
}

- (void)testWeekDaysDescription {
    XCTAssertNotNil([self.formatter descriptionOf:@"FREQ=WEEKLY;BYDAY=SU,TU,WE;"]);
    XCTAssertEqualObjects([self.formatter descriptionOf:@"FREQ=WEEKLY;"], @"Every week on Sun, Tue, Wed");
}

- (void)testMonthlyDescriptionWithInterval {
    XCTAssertEqualObjects([self.formatter descriptionOf:@"FREQ=MONTHLY;INTERVAL=2;"], @"Every 2 months");
}

- (void)testMonthlyDescriptionWithDays {
    XCTAssertNotNil([self.formatter descriptionOf:@"FREQ=MONTHLY;BYMONTHDAY=10,15;"]);
    XCTAssertEqualObjects([self.formatter descriptionOf:@"FREQ=MONTHLY;BYMONTHDAY=10,15;"], @"Every month on the 10th and 15th");
}



@end
