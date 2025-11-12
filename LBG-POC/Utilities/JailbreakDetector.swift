//
//  JailbreakDetector.swift
//  LBG-POC
//
//  Created by Manishankar KP on 11/11/25.
//

import Foundation

struct JailbreakDetector {
    static func isDeviceJailbroken() -> Bool {
        #if targetEnvironment(simulator)
        return false
        #else

        let fileManager = FileManager.default
        let paths = [
            "/Applications/Cydia.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/usr/sbin/sshd",
            "/etc/apt"
        ]
        for path in paths where fileManager.fileExists(atPath: path) {
                return true
        }

        // try writing to a system location
        let testPath = "/private/jailbreak_test.txt"
        do {
            try "test".write(toFile: testPath, atomically: true, encoding: .utf8)
            // cleanup
            try? fileManager.removeItem(atPath: testPath)
            return true
        } catch {
            return false
        }
        #endif
    }
}
