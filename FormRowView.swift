//
//  FormRowView.swift
//

import SwiftUI

struct FormRowView: View {
    let icon: String
    let title: String
    let value: String
    var iconColor: Color = AppTheme.primary
    var action: (() -> Void)?

    var body: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .foregroundStyle(iconColor)
                    .frame(width: 28)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(AppTheme.captionFont(12))
                        .foregroundStyle(AppTheme.textSecondary)
                    Text(value)
                        .font(AppTheme.bodyFont(15).weight(.medium))
                        .foregroundStyle(AppTheme.textPrimary)
                }
                Spacer()
                Image(systemName: "chevron.left")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.textSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(AppTheme.fieldBackground.opacity(0.6))
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusMedium, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(action == nil)
    }
}
