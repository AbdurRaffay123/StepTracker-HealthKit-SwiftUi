/*import SwiftUI

struct HeartRateCard: View {
    @ObservedObject var healthScore = HealthScore()

    var body: some View {
        ZStack {
            Color(.systemGray5).cornerRadius(15)

            VStack(spacing: 20) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Heart Rate").font(.headline)
                        Text("Live BPM").font(.caption).foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                }
                .padding(.horizontal)

                HStack {
                    Text("\(healthScore.heartRateValue)")
                        .font(.system(size: 30))
                    Text("BPM")
                        .font(.body)
                        .fontWeight(.bold)
                        .foregroundColor(.red)
                        .padding(.bottom, 8.0)
                }
            }
            .padding()
            .onAppear {
                start()
            }
        }
    }

    func start() {
        requestHealthKitAccess()
        healthScore.startHeartRateQuery(quantityTypeIdentifier: .heartRate)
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
*/
