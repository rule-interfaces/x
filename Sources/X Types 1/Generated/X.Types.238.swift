public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateRuleProblem: Hashable, Sendable, JSON.Coded {
        public var title: String
        public let type: X.DuplicateRuleProblem.TypeValue
        public var value: String
        public var detail: String?
        public var id: String?

        public init(title: String, value: String, detail: String? = nil, id: String? = nil) {
            self.title = title
            self.value = value
            self.detail = detail
            self.id = id
            self.type = .httpsApiTwitterCom2ProblemsDuplicateRules
        }

        private init(title: String, type: X.DuplicateRuleProblem.TypeValue, value: String, detail: String?, id: String?) {
            self.title = title
            self.type = type
            self.value = value
            self.detail = detail
            self.id = id
        }
    }
}

extension X.DuplicateRuleProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.DuplicateRuleProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiTwitterCom2ProblemsDuplicateRules = "https://api.twitter.com/2/problems/duplicate-rules"
    }
}
