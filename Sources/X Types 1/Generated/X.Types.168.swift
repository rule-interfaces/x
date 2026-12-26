public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotAuthorizedForFieldProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var field: String
        public var title: String
        public let type: X.NotAuthorizedForFieldProblem.TypeValue
        public var parameter: String?
        public var resourceId: String?
        public var resourceType: String?
        public var section: String?
        public var status: Int64?
        public var value: String?

        public init(
            detail: String,
            field: String,
            title: String,
            parameter: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            section: String? = nil,
            status: Int64? = nil,
            value: String? = nil
        ) {
            self.detail = detail
            self.field = field
            self.title = title
            self.parameter = parameter
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.section = section
            self.status = status
            self.value = value
            self.type = .httpsApiXCom2ProblemsNotAuthorizedForField
        }

        private init(
            detail: String,
            field: String,
            title: String,
            type: X.NotAuthorizedForFieldProblem.TypeValue,
            parameter: String?,
            resourceId: String?,
            resourceType: String?,
            section: String?,
            status: Int64?,
            value: String?
        ) {
            self.detail = detail
            self.field = field
            self.title = title
            self.type = type
            self.parameter = parameter
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.section = section
            self.status = status
            self.value = value
        }
    }
}

extension X.NotAuthorizedForFieldProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.NotAuthorizedForFieldProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsNotAuthorizedForField = "https://api.x.com/2/problems/not-authorized-for-field"
    }
}
