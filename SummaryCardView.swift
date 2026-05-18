//
//  SummaryCardView.swift
//

import SwiftUI

struct SummaryCardView: View {
    enum Kind { case income, expense }

    let kind: Kind
    let amount: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: kind == .income ? "arrow.up.right" : "arrow.down.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(kind == .income ? AppTheme.income : AppTheme.expense)
                    .padding(6)
                    .background(kind == .income ? AppTheme.incomeSoft : AppTheme.expenseSoft)
                    .clipShape(Circle())
                Spacer()
            }
            Text(kind == .income ? "إجمالي الدخل" : "إجمالي المصروفات")
                .font(AppTheme.captionFont(12))
                .foregroundStyle(AppTheme.textSecondary)
            Text(Formatters.money(amount))
                .font(AppTheme.titleFont(16))
                .foregroundStyle(kind == .income ? AppTheme.income : AppTheme.expense)
                .minimumScaleFactor(0.8)
                .lineLimit(1)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .appCard()
    }
}
