//
//  ReportsView.swift — Screen 5: التقارير والإحصائيات
//

import SwiftUI
import Charts

struct ReportsView: View {
    @ObservedObject var viewModel: ReportsViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    HStack {
                        Text("التقارير")
                            .font(AppTheme.titleFont(22))
                        Spacer()
                        Menu {
                            ForEach(1...12, id: \.self) { month in
                                Button(monthName(month)) {
                                    var comps = DateComponents()
                                    comps.year = 2024
                                    comps.month = month
                                    comps.day = 1
                                    viewModel.selectedMonth = Calendar.current.date(from: comps) ?? .now
                                }
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Text(viewModel.monthTitle)
                                    .font(AppTheme.captionFont())
                                Image(systemName: "chevron.down")
                                    .font(.caption2)
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(AppTheme.fieldBackground)
                            .clipShape(Capsule())
                        }
                    }
                    .padding(.horizontal, AppTheme.horizontalPadding)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("إجمالي المصروفات")
                            .font(AppTheme.captionFont())
                            .foregroundStyle(.white.opacity(0.9))
                        Text(Formatters.money(viewModel.totalMonthlyExpenses))
                            .font(AppTheme.amountFont(26))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(22)
                    .background(
                        LinearGradient(
                            colors: [AppTheme.primary, AppTheme.primaryDark],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusLarge, style: .continuous))
                    .padding(.horizontal, AppTheme.horizontalPadding)

                    chartCard(title: "المصروفات حسب الفئة") {
                        HStack(alignment: .center, spacing: 16) {
                            Chart(viewModel.donutSlices) { slice in
                                SectorMark(
                                    angle: .value("المبلغ", slice.amount > 0 ? slice.amount : slice.percent),
                                    innerRadius: .ratio(0.55),
                                    angularInset: 2
                                )
                                .foregroundStyle(Color(hex: slice.colorHex))
                            }
                            .frame(width: 140, height: 140)

                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(viewModel.donutSlices.prefix(5)) { slice in
                                    HStack(spacing: 8) {
                                        Circle()
                                            .fill(Color(hex: slice.colorHex))
                                            .frame(width: 8, height: 8)
                                        Text(slice.name)
                                            .font(AppTheme.captionFont(12))
                                        Spacer()
                                        Text(String(format: "%.0f%%", slice.percent))
                                            .font(AppTheme.captionFont(12))
                                            .foregroundStyle(AppTheme.textSecondary)
                                    }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }

                    chartCard(title: "المصروفات على مدار الشهر") {
                        Chart(viewModel.dailyPoints) { point in
                            LineMark(
                                x: .value("اليوم", point.day),
                                y: .value("المبلغ", point.amount)
                            )
                            .foregroundStyle(AppTheme.primary)
                            .interpolationMethod(.catmullRom)

                            AreaMark(
                                x: .value("اليوم", point.day),
                                y: .value("المبلغ", point.amount)
                            )
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [AppTheme.primary.opacity(0.3), .clear],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .interpolationMethod(.catmullRom)
                        }
                        .chartXAxis {
                            AxisMarks(values: .automatic) { _ in
                                AxisValueLabel()
                            }
                        }
                        .frame(height: 180)
                    }
                }
                .padding(.bottom, 100)
                .padding(.top, 8)
            }
            .appBackground()
            .navigationBarHidden(true)
        }
    }

    @ViewBuilder
    private func chartCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(AppTheme.titleFont(16))
            content()
        }
        .padding(18)
        .appCard()
        .padding(.horizontal, AppTheme.horizontalPadding)
    }

    private func monthName(_ month: Int) -> String {
        var comps = DateComponents()
        comps.year = 2024
        comps.month = month
        comps.day = 1
        guard let date = Calendar.current.date(from: comps) else { return "" }
        return Formatters.monthYear.string(from: date)
    }
}
