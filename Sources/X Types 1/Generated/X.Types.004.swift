public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScheduledBroadcastRecurrence: Hashable, Sendable, JSON.Coded {
        public var frequency: X.CreateScheduledBroadcastRecurrence.Frequency
        public var repeats: String

        public init(frequency: X.CreateScheduledBroadcastRecurrence.Frequency, repeats: String) {
            self.frequency = frequency
            self.repeats = repeats
        }
    }
}

extension X.CreateScheduledBroadcastRecurrence.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Daily": .daily
            case "Weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "Daily"
        case .weekly: "Weekly"
        case .other(let value): value
        }
    }
}

extension X.CreateScheduledBroadcastRecurrence {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}
