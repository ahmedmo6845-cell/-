//
//  CustomTabBar.swift — 5-tab floating bar matching reference
//

import SwiftUI

enum AppTab: Int, CaseIterable, Identifiable {
    case settings, reports, home, history, add

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .settings: return "الإعدادات"
        case .reports: return "التقارير"
        case .home: return "الرئيسية"
        case .history: return "السجل"
        case .add: return "إضافة"
        }
    }

    var icon: String {
        switch self {
        case .settings: return "gearshape.fill"
        case .reports: return "chart.pie.fill"
        case .home: return "house.fill"
        case .history: return "clock.fill"
        case .add: return "plus"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selected: AppTab
    var onAdd: () -> Void

    @Environment(\.colorScheme) private var scheme

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases) { tab in
                if tab == .add {
                    addButton
                } else {
                    tabButton(tab)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.top, 10)
        .padding(.bottom, 8)
        .background(
            (scheme == .dark ? AppTheme.cardDark : AppTheme.cardLight)
                .shadow(color: .black.opacity(0.1), radius: 16, y: -4)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .padding(.horizontal, 16)
    }

    private func tabButton(_ tab: AppTab) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) { selected = tab }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 20))
                Text(tab.title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundStyle(selected == tab ? AppTheme.primary : AppTheme.textSecondary)
            .frame(maxWidth: .infinity)
        }
    }

    private var addButton: some View {
        Button(action: onAdd) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [AppTheme.primary, AppTheme.primaryDark],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 52, height: 52)
                    .shadow(color: AppTheme.primary.opacity(0.4), radius: 8, y: 4)
                Image(systemName: "plus")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
            }
            .offset(y: -16)
            .frame(maxWidth: .infinity)
        }
    }
}
