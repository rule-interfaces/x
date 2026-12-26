public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotMessageableProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public let type: X.RecipientNotMessageableProblem.TypeValue
        public var status: Int64?

        public init(detail: String, title: String, status: Int64? = nil) {
            self.detail = detail
            self.title = title
            self.status = status
            self.type = .httpsApiXCom2ProblemsRecipientNotMessageable
        }

        private init(detail: String, title: String, type: X.RecipientNotMessageableProblem.TypeValue, status: Int64?) {
            self.detail = detail
            self.title = title
            self.type = type
            self.status = status
        }
    }
}

extension X.RecipientNotMessageableProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.RecipientNotMessageableProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsRecipientNotMessageable = "https://api.x.com/2/problems/recipient-not-messageable"
    }
}
