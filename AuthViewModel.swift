//
//  AuthViewModel.swift
//

import Foundation
import LocalAuthentication

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var errorMessage: String?
    @Published var isLoading = false

    func login() async {
        isLoading = true
        errorMessage = nil
        try? await Task.sleep(nanoseconds: 600_000_000)
        if email.isEmpty || password.isEmpty {
            errorMessage = "يرجى إدخال البريد وكلمة المرور"
        } else {
            isAuthenticated = true
        }
        isLoading = false
    }

    func authenticateWithBiometrics() async {
        let context = LAContext()
        var err: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err) else {
            errorMessage = "Face ID غير متاح على هذا الجهاز"
            return
        }
        do {
            let success = try await context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: "تسجيل الدخول إلى حساباتي"
            )
            if success { isAuthenticated = true }
        } catch {
            errorMessage = "فشل التحقق البيومتري"
        }
    }
}
