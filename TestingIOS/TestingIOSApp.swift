//
//  TestingIOSApp.swift
//  TestingIOS
//
//  Created by apple on 24/11/26.
//

import SwiftUI
import SwiftData

@main
struct TestingIOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: TodoItem.self)
    }
}
