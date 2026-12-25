public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActivitySubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetActivitySubscriptionsResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.GetActivitySubscriptionsResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivitySubscriptionFilter: Hashable, Sendable, JSON.Coded {
        public var direction: X.CreateActivitySubscriptionFilter.Direction?
        public var keyword: String?
        public var qualifiers: JSON?
        public var userId: String?

        public init(direction: X.CreateActivitySubscriptionFilter.Direction? = nil, keyword: String? = nil, qualifiers: JSON? = nil, userId: String? = nil) {
            self.direction = direction
            self.keyword = keyword
            self.qualifiers = qualifiers
            self.userId = userId
        }
    }
}

extension X.CreateActivitySubscriptionFilter {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inbound
        case outbound
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inbound": .inbound
                case "outbound": .outbound
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inbound: "inbound"
            case .outbound: "outbound"
            case .other(let value): value
            }
        }
    }
}
