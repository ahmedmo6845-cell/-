//
//  CategoriesView.swift — Screen 6: إدارة التصنيفات
//

import SwiftUI

struct CategoriesView: View {
    @ObservedObject var viewModel: CategoriesViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HStack {
                    Text("التصنيفات")
                        .font(AppTheme.titleFont(22))
                    Spacer()
                    Button {
                        viewModel.showAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundStyle(AppTheme.primary)
                    }
                }
                .padding(.horizontal)

                TypeSegmentControl(selected: $viewModel.selectedType)
                    .padding(.horizontal)

                List {
                    ForEach(viewModel.filtered) { category in
                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(category.color.opacity(0.15))
                                    .frame(width: 44, height: 44)
                                Image(systemName: category.iconName)
                                    .foregroundStyle(category.color)
                            }
                            Text(category.name)
                                .font(AppTheme.bodyFont(16).weight(.medium))
                            Spacer()
                            Image(systemName: "chevron.left")
                                .font(.caption)
                                .foregroundStyle(AppTheme.textSecondary)
                        }
                        .listRowBackground(Color.clear)
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { viewModel.delete(viewModel.filtered[$0]) }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
            .appBackground()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إغلاق") { dismiss() }
                }
            }
            .sheet(isPresented: $viewModel.showAddSheet) {
                addCategorySheet
            }
        }
    }

    private var addCategorySheet: some View {
        NavigationStack {
            Form {
                TextField("اسم التصنيف", text: $viewModel.newName)
                Picker("الأيقونة", selection: $viewModel.newIcon) {
                    ForEach(["tag.fill", "house.fill", "car.fill", "fork.knife", "bag.fill"], id: \.self) { icon in
                        Label(icon, systemImage: icon).tag(icon)
                    }
                }
            }
            .navigationTitle("تصنيف جديد")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { viewModel.showAddSheet = false }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("حفظ") { viewModel.addCategory() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
