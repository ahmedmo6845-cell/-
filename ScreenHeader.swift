//
//  ScreenHeader.swift
//

import SwiftUI

struct ScreenHeader: View {
    let title: String
    var leadingIcon: String?
    var trailingIcon: String?
    var onLeading: (() -> Void)?
    var onTrailing: (() -> Void)?

    var body: some View {
        HStack {
            if let leadingIcon {
                Button { onLeading?() } label: {
                    Image(systemName: leadingIcon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(AppTheme.textPrimary)
                        .frame(width: 44, height: 44)
                }
            } else {
                Color.clear.frame(width: 44, height: 44)
            }

            Spacer()

            Text(title)
                .font(AppTheme.titleFont(20))

            Spacer()

            if let trailingIcon {
                Button { onTrailing?() } label: {
                    Image(systemName: trailingIcon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(AppTheme.textPrimary)
                        .frame(width: 44, height: 44)
                }
            } else {
                Color.clear.frame(width: 44, height: 44)
            }
        }
        .padding(.horizontal, 8)
    }
}
