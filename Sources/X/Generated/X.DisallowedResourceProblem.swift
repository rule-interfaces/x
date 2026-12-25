public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisallowedResourceProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public var type: String
        public var resourceId: String?
        public var resourceType: String?
        public var section: String?
        public var status: Int64?

        public init(detail: String, title: String, type: String, resourceId: String? = nil, resourceType: String? = nil, section: String? = nil, status: Int64? = nil) {
            self.detail = detail
            self.title = title
            self.type = type
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.section = section
            self.status = status
        }
    }
}
