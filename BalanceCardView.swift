//
//  BalanceCardView.swift
//

import SwiftUI

struct BalanceCardView: View {
    let balance: Double

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("الرصيد الحالي")
                    .font(AppTheme.captionFont())
                    .foregroundStyle(.white.opacity(0.9))
                Text(Formatters.money(balance))
                    .font(AppTheme.amountFont(28))
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(.white.opacity(0.15))
                    .frame(width: 72, height: 72)
                Image(systemName: "wallet.pass.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.white)
                Image(systemName: "dollarsign.circle.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.yellow)
                    .offset(x: 28, y: -24)
            }
        }
        .padding(22)
        .background(
            LinearGradient(
                colors: [AppTheme.balanceGradientStart, AppTheme.balanceGradientEnd],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusLarge, style: .continuous))
        .shadow(color: AppTheme.balanceGradientEnd.opacity(0.35), radius: 14, y: 6)
    }
}
