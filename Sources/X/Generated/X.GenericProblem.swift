public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public var type: String
        public var limit: Int64?
        public var limitScope: X.GenericProblem.LimitScope?
        public var limitWindow: String?
        public var remaining: Int64?
        public var reset: Int64?
        public var retryAfter: Int64?
        public var status: Int64?

        public init(
            detail: String,
            title: String,
            type: String,
            limit: Int64? = nil,
            limitScope: X.GenericProblem.LimitScope? = nil,
            limitWindow: String? = nil,
            remaining: Int64? = nil,
            reset: Int64? = nil,
            retryAfter: Int64? = nil,
            status: Int64? = nil
        ) {
            self.detail = detail
            self.title = title
            self.type = type
            self.limit = limit
            self.limitScope = limitScope
            self.limitWindow = limitWindow
            self.remaining = remaining
            self.reset = reset
            self.retryAfter = retryAfter
            self.status = status
        }
    }
}

extension X.GenericProblem {
    public enum LimitScope: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case app
        case user
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "app": .app
                case "user": .user
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .app: "app"
            case .user: "user"
            case .other(let value): value
            }
        }
    }
}
