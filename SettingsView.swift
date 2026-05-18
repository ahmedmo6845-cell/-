//
//  SettingsView.swift — Screen 7: الإعدادات
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var store: DataStore
    @EnvironmentObject private var settings: SettingsViewModel
    @State private var showCategories = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Text("الإعدادات")
                        .font(AppTheme.titleFont(22))
                        .frame(maxWidth: .infinity)
                        .padding(.top, 8)

                    profileHeader

                    VStack(spacing: 0) {
                        settingsRow(icon: "dollarsign.circle", title: "العملة", value: settings.selectedCurrency)
                        Divider().padding(.leading, 52)
                        settingsToggle(icon: "icloud", title: "نسخ iCloud احتياطي", isOn: $settings.iCloudBackup)
                        Divider().padding(.leading, 52)
                        settingsRow(icon: "lock.rotation", title: "تغيير كلمة المرور", value: "")
                        Divider().padding(.leading, 52)
                        settingsToggle(icon: "faceid", title: "Face ID", isOn: $settings.faceIDEnabled)
                        Divider().padding(.leading, 52)
                        settingsToggle(icon: "moon.fill", title: "الوضع الليلي", isOn: $settings.darkModeEnabled)
                        Divider().padding(.leading, 52)
                        settingsRow(icon: "globe", title: "اللغة", value: settings.selectedLanguage)
                        Divider().padding(.leading, 52)
                        Button {
                            showCategories = true
                        } label: {
                            settingsRow(icon: "square.grid.2x2", title: "إدارة التصنيفات", value: "", showChevron: true)
                        }
                        Divider().padding(.leading, 52)
                        settingsRow(icon: "info.circle", title: "عن التطبيق", value: "v1.0")
                    }
                    .appCard()
                    .padding(.horizontal, AppTheme.horizontalPadding)
                }
                .padding(.bottom, 100)
            }
            .appBackground()
            .navigationBarHidden(true)
            .sheet(isPresented: $showCategories) {
                CategoriesView(viewModel: CategoriesViewModel(store: store))
            }
        }
    }

    private var profileHeader: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [AppTheme.primary, AppTheme.primaryDark],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)
                Text(String((store.currentUser?.name.first).map(String.init) ?? "أ"))
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(.white)
            }
            Text(store.currentUser?.name ?? "أحمد محمد")
                .font(AppTheme.titleFont(18))
            Text(store.currentUser?.email ?? "ahmed@example.com")
                .font(AppTheme.captionFont())
                .foregroundStyle(AppTheme.textSecondary)
        }
    }

    @ViewBuilder
    private func settingsRow(icon: String, title: String, value: String, showChevron: Bool = false) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(AppTheme.primary)
                .frame(width: 28)
            Text(title)
                .font(AppTheme.bodyFont())
            Spacer()
            if !value.isEmpty {
                Text(value)
                    .font(AppTheme.captionFont())
                    .foregroundStyle(AppTheme.textSecondary)
            }
            if showChevron || value.isEmpty && title != "تغيير كلمة المرور" {
                Image(systemName: "chevron.left")
                    .font(.caption)
                    .foregroundStyle(AppTheme.textSecondary)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
    }

    private func settingsToggle(icon: String, title: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(AppTheme.primary)
                .frame(width: 28)
            Text(title)
                .font(AppTheme.bodyFont())
            Spacer()
            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(AppTheme.primary)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 10)
    }
}
