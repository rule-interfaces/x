public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotAuthorizedForFieldProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var field: String
        public var title: String
        public var type: String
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
            type: String,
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
