//
//  LBG_POCApp.swift
//  LBG-POC
//
//  Created by Manishankar KP on 11/11/25.
//

import SwiftUI

@main
struct LBG_POCApp: App {
    
    init() {
            // Detect if running in UI test mode
            if CommandLine.arguments.contains("--uitesting") {
                print("Running in UI Test Mode")
            }
        }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
