import SwiftUI
import SwiftUICharts

struct ActivityCard: View {
    @State private var weekdaySteps: [String: Double] = [:]
    @State private var showChart = false
    @ObservedObject var healthScore = HealthScore()

    let orderedWeekdays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]

    var sortedSteps: [(String, Double)] {
        orderedWeekdays.map { ($0, weekdaySteps[$0] ?? 0) }
    }

    var body: some View {
        ZStack {
            Color(.systemGray5).cornerRadius(15)

            VStack(spacing: 20) {
                if showChart {
                    BarChartView(
                        data: ChartData(values: sortedSteps),
                        title: "Daily Steps",
                        legend: "Last 7 Days",
                        style: Styles.barChartStyleOrangeLight,
                        form: ChartForm.medium
                    )
                }

                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Daily Steps").font(.headline)
                        Text("Goal: 10,000").font(.caption).foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "figure.walk")
                        .foregroundColor(.green)
                }

                if showChart {
                    Text("Total: \(Int(sortedSteps.reduce(0) { $0 + $1.1 }))")
                        .font(.title2)
                }

                Button("Fetch Steps") {
                    healthScore.fetchStepCountByWeekday { steps in
                        self.weekdaySteps = steps
                        self.showChart = true
                    }
                }
            }
            .padding()
            .onAppear {
                requestHealthKitAccess()
            }
        }
    }

    func requestHealthKitAccess() {
        healthScore.requestAuthorization { success, error in
            if let error = error {
                print("HealthKit Auth Failed: \(error.localizedDescription)")
            } else {
                print("HealthKit Auth was successful")
            }
        }
    }
}
