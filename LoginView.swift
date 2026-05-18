//
//  LoginView.swift — Screen 1: تسجيل الدخول
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var auth: AuthViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Spacer(minLength: 40)

                VStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .fill(AppTheme.primary.opacity(0.12))
                            .frame(width: 100, height: 100)
                        Image(systemName: "wallet.pass.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(AppTheme.primary)
                        Image(systemName: "dollarsign.circle.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(.yellow)
                            .offset(x: 32, y: -28)
                    }

                    Text("حساباتي")
                        .font(AppTheme.titleFont(32))
                    Text("إدارة مالية ذكية")
                        .font(AppTheme.bodyFont())
                        .foregroundStyle(AppTheme.textSecondary)
                }

                Button {
                    Task { await auth.authenticateWithBiometrics() }
                } label: {
                    VStack(spacing: 8) {
                        Image(systemName: "faceid")
                            .font(.system(size: 40))
                        Text("Face ID")
                            .font(AppTheme.captionFont())
                    }
                    .foregroundStyle(AppTheme.primary)
                    .frame(width: 88, height: 88)
                    .background(AppTheme.primary.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                }

                VStack(spacing: 14) {
                    AppTextField(icon: "envelope", placeholder: "البريد الإلكتروني", text: $auth.email)
                    AppTextField(icon: "lock", placeholder: "كلمة المرور", text: $auth.password, isSecure: true)
                }

                if let error = auth.errorMessage {
                    Text(error)
                        .font(AppTheme.captionFont())
                        .foregroundStyle(AppTheme.expense)
                }

                PrimaryButton(title: "تسجيل الدخول", isLoading: auth.isLoading) {
                    Task { await auth.login() }
                }

                Button("نسيت كلمة المرور؟") {}
                    .font(AppTheme.captionFont())
                    .foregroundStyle(AppTheme.primary)

                HStack(spacing: 4) {
                    Text("ليس لديك حساب؟")
                        .foregroundStyle(AppTheme.textSecondary)
                    Button("إنشاء حساب") {}
                        .foregroundStyle(AppTheme.primary)
                }
                .font(AppTheme.captionFont())

                Spacer(minLength: 24)
            }
            .padding(.horizontal, AppTheme.horizontalPadding)
        }
        .appBackground()
    }
}
