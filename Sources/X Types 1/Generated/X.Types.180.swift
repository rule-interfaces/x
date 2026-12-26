public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCappedProblem: Hashable, Sendable, JSON.Coded {
        public var cap: Int64
        public var detail: String
        public var title: String
        public let type: X.UsageCappedProblem.TypeValue
        public var used: Int64
        public var status: Int64?

        public init(cap: Int64, detail: String, title: String, used: Int64, status: Int64? = nil) {
            self.cap = cap
            self.detail = detail
            self.title = title
            self.used = used
            self.status = status
            self.type = .httpsApiXCom2ProblemsUsageCapped
        }

        private init(cap: Int64, detail: String, title: String, type: X.UsageCappedProblem.TypeValue, used: Int64, status: Int64?) {
            self.cap = cap
            self.detail = detail
            self.title = title
            self.type = type
            self.used = used
            self.status = status
        }
    }
}

extension X.UsageCappedProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.UsageCappedProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsUsageCapped = "https://api.x.com/2/problems/usage-capped"
    }
}
