//
//  PreviewHelpers.swift
//

import SwiftUI

#Preview("Login") {
    LoginView()
        .environmentObject(AuthViewModel())
        .environment(\.layoutDirection, .rightToLeft)
}

#Preview("Home") {
    let store = DataStore()
    return HomeView(viewModel: TransactionViewModel(store: store))
        .environment(\.layoutDirection, .rightToLeft)
}
