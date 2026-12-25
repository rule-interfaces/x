public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldUnauthorizedProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var field: String
        public var title: String
        public let type: X.FieldUnauthorizedProblem.TypeValue
        public var resourceType: String?
        public var section: String?
        public var status: Int64?

        public init(detail: String, field: String, title: String, resourceType: String? = nil, section: String? = nil, status: Int64? = nil) {
            self.detail = detail
            self.field = field
            self.title = title
            self.resourceType = resourceType
            self.section = section
            self.status = status
            self.type = .httpsApiXCom2ProblemsFieldUnauthorized
        }

        private init(detail: String, field: String, title: String, type: X.FieldUnauthorizedProblem.TypeValue, resourceType: String?, section: String?, status: Int64?) {
            self.detail = detail
            self.field = field
            self.title = title
            self.type = type
            self.resourceType = resourceType
            self.section = section
            self.status = status
        }
    }
}

extension X.FieldUnauthorizedProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded {
        case httpsApiXCom2ProblemsFieldUnauthorized = "https://api.x.com/2/problems/field-unauthorized"
    }
}
