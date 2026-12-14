import Foundation

public enum PersonalGoal: String, Codable, CaseIterable, Identifiable {
    case dailyBalance = "Feel more balanced"
    case fitness = "Feel fitter"
    case sleep = "Rest better"
    case lookAndFeel = "Look & feel better"

    public var id: String { rawValue }
}

public enum ProfileSource: String, Codable {
    case enteredByUser
    case sampleOnly
}

public struct PersonProfile: Codable, Equatable {
    public var name: String
    public var ageYears: Int?
    public var heightCm: Double?
    public var weightKg: Double?
    public var goal: PersonalGoal
    public var source: ProfileSource

    public init(name: String, ageYears: Int? = nil, heightCm: Double? = nil,
                weightKg: Double? = nil, goal: PersonalGoal = .dailyBalance,
                source: ProfileSource = .enteredByUser) {
        self.name = name
        self.ageYears = ageYears
        self.heightCm = heightCm
        self.weightKg = weightKg
        self.goal = goal
        self.source = source
    }

    public static let exampleProfile = PersonProfile(
        name: "Example", ageYears: 30, heightCm: 175,
        weightKg: 70, goal: .fitness, source: .sampleOnly
    )
}

public enum ActivityKind: String, Codable {
    case walk
}

public struct ActivityRecord: Codable, Identifiable, Equatable {
    public let id: UUID
    public let kind: ActivityKind
    public let minutes: Int
    public let recordedAt: Date

    public init(id: UUID = UUID(), kind: ActivityKind, minutes: Int, recordedAt: Date = Date()) {
        self.id = id
        self.kind = kind
        self.minutes = minutes
        self.recordedAt = recordedAt
    }
}

public struct PoiseData: Codable, Equatable {
    public var profile: PersonProfile?
    public var activities: [ActivityRecord]

    public init(profile: PersonProfile? = nil, activities: [ActivityRecord] = []) {
        self.profile = profile
        self.activities = activities
    }
}
