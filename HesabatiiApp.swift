//
//  HesabatiiApp.swift
//  حساباتي — Personal finance (iOS 17+, SwiftUI, MVVM)
//

import SwiftUI

@main
struct HesabatiiApp: App {
    @StateObject private var persistence = PersistenceController.shared
    @StateObject private var settings = SettingsViewModel()
    @StateObject private var auth = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(persistence)
                .environmentObject(settings)
                .environmentObject(auth)
                .environment(\.layoutDirection, .rightToLeft)
                .preferredColorScheme(settings.preferredColorScheme)
        }
    }
}
