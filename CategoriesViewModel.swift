//
//  CategoriesViewModel.swift
//

import Foundation

@MainActor
final class CategoriesViewModel: ObservableObject {
    @Published var selectedType: TransactionType = .expense
    @Published var showAddSheet = false
    @Published var newName = ""
    @Published var newIcon = "tag.fill"
    @Published var newColorHex = "6C5CE7"

    @ObservedObject var store: DataStore

    init(store: DataStore) {
        self.store = store
    }

    var filtered: [Category] {
        store.categories(of: selectedType)
    }

    func addCategory() {
        guard !newName.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        let category = Category(
            name: newName,
            type: selectedType,
            iconName: newIcon,
            colorHex: newColorHex
        )
        store.addCategory(category)
        newName = ""
        showAddSheet = false
    }

    func delete(_ category: Category) {
        store.deleteCategory(category)
    }
}
