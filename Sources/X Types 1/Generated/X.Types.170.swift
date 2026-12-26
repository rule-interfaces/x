public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldHydrationFailureProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var field: String
        public var title: String
        public let type: X.FieldHydrationFailureProblem.TypeValue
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
            self.type = .httpsApiXCom2ProblemsFieldHydrationFailure
        }

        private init(detail: String, field: String, title: String, type: X.FieldHydrationFailureProblem.TypeValue, resourceType: String?, section: String?, status: Int64?) {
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

extension X.FieldHydrationFailureProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.FieldHydrationFailureProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsFieldHydrationFailure = "https://api.x.com/2/problems/field-hydration-failure"
    }
}
