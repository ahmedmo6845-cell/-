//
//  SettingsViewModel.swift
//

import SwiftUI

@MainActor
final class SettingsViewModel: ObservableObject {
    @AppStorage("faceIDEnabled") var faceIDEnabled = true
    @AppStorage("darkModeEnabled") var darkModeEnabled = false
    @AppStorage("iCloudBackup") var iCloudBackup = true
    @AppStorage("selectedCurrency") var selectedCurrency = "ر.س (ريال سعودي)"
    @AppStorage("selectedLanguage") var selectedLanguage = "العربية"

    var preferredColorScheme: ColorScheme? {
        darkModeEnabled ? .dark : nil
    }
}
