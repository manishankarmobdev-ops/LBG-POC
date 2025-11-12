//
//  JailbreakDetectorTests.swift
//  LBG-POCTests
//
//  Created by Manishankar KP on 12/11/25.
//

import XCTest
@testable import LBG_POC

final class JailbreakDetectorTests: XCTestCase {
    func testSimulatorReturnsFalse() {
        #if targetEnvironment(simulator)
        XCTAssertFalse(JailbreakDetector.isDeviceJailbroken())
        #else
        XCTAssertNotNil(JailbreakDetector.isDeviceJailbroken())
        #endif
    }
}
