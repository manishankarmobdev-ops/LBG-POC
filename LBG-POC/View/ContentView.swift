//
//  ContentView.swift
//  LBG-POC
//
//  Created by Manishankar KP on 12/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isJailbroken = JailbreakDetector.isDeviceJailbroken()
    @State private var showAlert = false
    
    var body: some View {
        Group {
            if isJailbroken {
                VStack {
                    Image(systemName: "lock.shield.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                    Text("This device appears to be jailbroken.")
                        .font(.headline)
                        .padding()
                    Text("For security reasons, the app cannot run on this device.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                .onAppear {
                    showAlert = true
                }
                .alert(isPresented: $showAlert) {
                    Alert(
                        title: Text("Security Warning"),
                        message: Text("Jailbroken device detected. App will exit."),
                        dismissButton: .destructive(Text("Exit")) {
                            exit(0)
                        }
                    )
                }
            } else {
                ProductListView() 
            }
        }
    }
}
