import Foundation

public enum DataConfidence: String {
    case provided = "You shared"
    case calculated = "Calculated"
    case notKnown = "Still learning"
}

public struct BodyInsight: Equatable {
    public let bmi: Double?
    public let category: String?
    public let confidence: DataConfidence
    public let explanation: String
}

public enum PoiseInsights {
    /// Adult BMI is a screening measure, NOT a diagnosis or body-fat measurement.
    public static func body(for profile: PersonProfile) -> BodyInsight {
        guard let height = profile.heightCm, let weight = profile.weightKg,
              height >= 100, height <= 250, weight >= 25, weight <= 350 else {
            return BodyInsight(
                bmi: nil, category: nil, confidence: .notKnown,
                explanation: "Add your height and weight only if you'd like a basic body reference."
            )
        }
        let bmi = weight / pow(height / 100.0, 2)
        let group: String
        switch bmi {
        case ..<18.5: group = "Below standard reference range"
        case ..<25: group = "Within standard reference range"
        case ..<30: group = "Above standard reference range"
        default: group = "Well above standard reference range"
        }
        return BodyInsight(
            bmi: bmi, category: group, confidence: .calculated,
            explanation: "BMI is calculated from height and weight. It is only a screening reference and cannot tell us your health or body composition."
        )
    }

    public static func littleTip(for profile: PersonProfile) -> String {
        switch profile.goal {
        case .fitness:
            return "If movement feels comfortable today, try a gentle 10-minute walk after a meal. Small steps count."
        case .sleep:
            return "Take a moment to notice how rested you feel today. We can learn about your sleep rhythm gradually."
        case .lookAndFeel:
            return "Feeling good in your body is personal. Let's learn which everyday habits make you feel your best."
        case .dailyBalance:
            return "Notice one small moment today when you feel good. That's a lovely place for us to start."
        }
    }

    public static func activityMinutes(in data: PoiseData, duringLastDays days: Int,
                                       now: Date = Date(), calendar: Calendar = .current) -> Int {
        guard days > 0, let lower = calendar.date(byAdding: .day, value: -days, to: now) else { return 0 }
        return data.activities
            .filter { $0.recordedAt >= lower && $0.recordedAt <= now }
            .reduce(0) { $0 + $1.minutes }
    }
}
