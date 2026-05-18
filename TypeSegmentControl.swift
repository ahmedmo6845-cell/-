//
//  TypeSegmentControl.swift — Income / Expense toggle
//

import SwiftUI

struct TypeSegmentControl: View {
    @Binding var selected: TransactionType

    var body: some View {
        HStack(spacing: 0) {
            segment(.expense)
            segment(.income)
        }
        .padding(4)
        .background(AppTheme.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusMedium, style: .continuous))
    }

    @ViewBuilder
    private func segment(_ type: TransactionType) -> some View {
        let isSelected = selected == type
        Button {
            withAnimation(.spring(response: 0.3)) { selected = type }
        } label: {
            Text(type.displayName)
                .font(AppTheme.bodyFont(15).weight(.semibold))
                .foregroundStyle(isSelected ? .white : AppTheme.textSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    isSelected
                        ? (type == .income ? AppTheme.income : AppTheme.expense)
                        : Color.clear
                )
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall, style: .continuous))
        }
    }
}
