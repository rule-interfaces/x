public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidRuleProblem: Hashable, Sendable, JSON.Coded {
        public var details: [String]
        public var title: String
        public let type: X.InvalidRuleProblem.TypeValue
        public var detail: String?
        public var value: String?

        public init(details: [String], title: String, detail: String? = nil, value: String? = nil) {
            self.details = details
            self.title = title
            self.detail = detail
            self.value = value
            self.type = .httpsApiTwitterCom2ProblemsInvalidRules
        }

        private init(details: [String], title: String, type: X.InvalidRuleProblem.TypeValue, detail: String?, value: String?) {
            self.details = details
            self.title = title
            self.type = type
            self.detail = detail
            self.value = value
        }
    }
}

extension X.InvalidRuleProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.InvalidRuleProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiTwitterCom2ProblemsInvalidRules = "https://api.twitter.com/2/problems/invalid-rules"
    }
}
