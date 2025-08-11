import Foundation
import HealthKit

class HealthScore: ObservableObject {
    let healthStore = HKHealthStore()
    let heartRateQuantity = HKUnit(from: "count/min")
    
    @Published var heartRateValue: Int = 0

    func requestAuthorization(completion: @escaping (Bool, Error?) -> Void) {
        guard let stepCountType = HKQuantityType.quantityType(forIdentifier: .stepCount),
              let heartRateType = HKQuantityType.quantityType(forIdentifier: .heartRate),
              let calorieType = HKQuantityType.quantityType(forIdentifier: .activeEnergyBurned)
        else { return }

        let readTypes: Set = [stepCountType, heartRateType, calorieType]
        healthStore.requestAuthorization(toShare: [], read: readTypes, completion: completion)
    }

    func fetchStepCountByWeekday(completion: @escaping ([String: Double]) -> Void) {
        guard let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount) else { return }

        let calendar = Calendar.current
        let now = Date()
        guard let startDate = calendar.date(byAdding: .day, value: -6, to: calendar.startOfDay(for: now)) else { return }

        var interval = DateComponents()
        interval.day = 1

        let predicate = HKQuery.predicateForSamples(withStart: startDate, end: now, options: .strictStartDate)

        let query = HKStatisticsCollectionQuery(
            quantityType: stepType,
            quantitySamplePredicate: predicate,
            options: [.cumulativeSum],
            anchorDate: calendar.startOfDay(for: now),
            intervalComponents: interval
        )

        query.initialResultsHandler = { _, results, _ in
            var weekdaySteps: [String: Double] = [:]
            if let statsCollection = results {
                let formatter = DateFormatter()
                formatter.dateFormat = "EEEE"
                statsCollection.enumerateStatistics(from: startDate, to: now) { statistics, _ in
                    if let sum = statistics.sumQuantity() {
                        let stepCount = sum.doubleValue(for: HKUnit.count())
                        let weekday = formatter.string(from: statistics.startDate)
                        weekdaySteps[weekday] = stepCount
                    }
                }
            }

            DispatchQueue.main.async {
                completion(weekdaySteps)
            }
        }

        healthStore.execute(query)
    }

    func startHeartRateQuery(quantityTypeIdentifier: HKQuantityTypeIdentifier) {
        let devicePredicate = HKQuery.predicateForObjects(from: [HKDevice.local()])
        
        let updateHandler: (HKAnchoredObjectQuery, [HKSample]?, [HKDeletedObject]?, HKQueryAnchor?, Error?) -> Void = {
            _, samples, _, _, _ in
            guard let samples = samples as? [HKQuantitySample] else { return }
            self.process(samples, type: quantityTypeIdentifier)
        }

        let query = HKAnchoredObjectQuery(
            type: HKObjectType.quantityType(forIdentifier: quantityTypeIdentifier)!,
            predicate: devicePredicate,
            anchor: nil,
            limit: HKObjectQueryNoLimit,
            resultsHandler: updateHandler
        )

        query.updateHandler = updateHandler
        healthStore.execute(query)
    }

    func process(_ samples: [HKQuantitySample], type: HKQuantityTypeIdentifier) {
        var lastHeartRate = 0.0
        for sample in samples {
            if type == .heartRate {
                lastHeartRate = sample.quantity.doubleValue(for: heartRateQuantity)
            }
        }
        DispatchQueue.main.async {
            self.heartRateValue = Int(lastHeartRate)
        }
    }
}
