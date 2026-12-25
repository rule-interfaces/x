public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotAuthorizedForResourceProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var resourceType: String
        public var title: String
        public var type: String
        public var parameter: String?
        public var resourceId: String?
        public var section: String?
        public var status: Int64?
        public var value: String?

        public init(
            detail: String,
            resourceType: String,
            title: String,
            type: String,
            parameter: String? = nil,
            resourceId: String? = nil,
            section: String? = nil,
            status: Int64? = nil,
            value: String? = nil
        ) {
            self.detail = detail
            self.resourceType = resourceType
            self.title = title
            self.type = type
            self.parameter = parameter
            self.resourceId = resourceId
            self.section = section
            self.status = status
            self.value = value
        }
    }
}
