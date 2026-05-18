//
//  AddTransactionView.swift — Screen 3: إضافة عملية
//

import SwiftUI

struct AddTransactionView: View {
    @ObservedObject var viewModel: TransactionViewModel
    @Binding var isPresented: Bool

    @State private var type: TransactionType = .expense
    @State private var amountText = "250.00"
    @State private var selectedCategory: Category?
    @State private var date = Date()
    @State private var notes = ""
    @State private var paymentMethod: PaymentMethod = .cash
    @State private var showCategoryPicker = false
    @State private var showDatePicker = false
    @State private var showPaymentPicker = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    HStack {
                        Button { isPresented = false } label: {
                            Image(systemName: "chevron.right")
                                .font(.title3.weight(.semibold))
                        }
                        Spacer()
                        Text("إضافة عملية")
                            .font(AppTheme.titleFont(18))
                        Spacer()
                        Button { isPresented = false } label: {
                            Image(systemName: "xmark")
                                .font(.title3.weight(.semibold))
                        }
                    }
                    .padding(.horizontal)

                    TypeSegmentControl(selected: $type)
                        .padding(.horizontal)
                        .onChange(of: type) { _, newType in
                            selectedCategory = viewModel.store.categories(of: newType).first
                        }

                    VStack(spacing: 4) {
                        TextField("0.00", text: $amountText)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.center)
                            .font(AppTheme.amountFont(40))
                        Text(MockDataService.currencySymbol)
                            .font(AppTheme.captionFont())
                            .foregroundStyle(AppTheme.textSecondary)
                    }
                    .padding(.vertical, 8)

                    VStack(spacing: 12) {
                        FormRowView(
                            icon: "tag.fill",
                            title: "التصنيف",
                            value: selectedCategory?.name ?? "اختر التصنيف",
                            iconColor: selectedCategory?.color ?? AppTheme.primary
                        ) { showCategoryPicker = true }

                        FormRowView(
                            icon: "calendar",
                            title: "التاريخ",
                            value: Formatters.dayMonthYear.string(from: date),
                            iconColor: AppTheme.primary
                        ) { showDatePicker = true }

                        HStack(spacing: 14) {
                            Image(systemName: "note.text")
                                .foregroundStyle(AppTheme.primary)
                                .frame(width: 28)
                            TextField("ملاحظات (اختياري)", text: $notes)
                                .font(AppTheme.bodyFont())
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(AppTheme.fieldBackground.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusMedium, style: .continuous))

                        FormRowView(
                            icon: paymentMethod.iconName,
                            title: "طريقة الدفع",
                            value: paymentMethod.rawValue,
                            iconColor: AppTheme.primary
                        ) { showPaymentPicker = true }
                    }
                    .padding(.horizontal)

                    PrimaryButton(title: "حفظ العملية") {
                        save()
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
                .padding(.vertical)
            }
            .appBackground()
            .onAppear {
                selectedCategory = viewModel.store.categories(of: type).first
            }
            .sheet(isPresented: $showCategoryPicker) {
                categoryPicker
            }
            .sheet(isPresented: $showDatePicker) {
                NavigationStack {
                    DatePicker("التاريخ", selection: $date, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .environment(\.locale, Locale(identifier: "ar_SA"))
                        .padding()
                        .navigationTitle("اختر التاريخ")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("تم") { showDatePicker = false }
                            }
                        }
                }
                .presentationDetents([.medium])
            }
            .confirmationDialog("طريقة الدفع", isPresented: $showPaymentPicker) {
                ForEach(PaymentMethod.allCases) { method in
                    Button(method.rawValue) { paymentMethod = method }
                }
            }
        }
    }

    private var categoryPicker: some View {
        NavigationStack {
            List(viewModel.store.categories(of: type)) { cat in
                Button {
                    selectedCategory = cat
                    showCategoryPicker = false
                } label: {
                    HStack {
                        Image(systemName: cat.iconName)
                            .foregroundStyle(cat.color)
                        Text(cat.name)
                    }
                }
            }
            .navigationTitle("التصنيف")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { showCategoryPicker = false }
                }
            }
        }
    }

    private func save() {
        guard let category = selectedCategory else { return }
        let amount = Double(amountText.replacingOccurrences(of: ",", with: ".")) ?? 0
        viewModel.add(
            type: type,
            amount: amount,
            category: category,
            date: date,
            notes: notes,
            paymentMethod: paymentMethod
        )
        isPresented = false
    }
}
