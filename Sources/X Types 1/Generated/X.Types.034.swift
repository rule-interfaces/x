public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivitySubscriptionFilter: Hashable, Sendable, JSON.Coded {
        public var direction: X.ActivitySubscriptionFilter.Direction?
        public var keyword: String?
        public var qualifiers: [String: String]?
        public var userId: String?

        public init(direction: X.ActivitySubscriptionFilter.Direction? = nil, keyword: String? = nil, qualifiers: [String: String]? = nil, userId: String? = nil) {
            self.direction = direction
            self.keyword = keyword
            self.qualifiers = qualifiers
            self.userId = userId
        }
    }
}

extension X.ActivitySubscriptionFilter.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension X.ActivitySubscriptionFilter {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}
