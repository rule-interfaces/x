public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceUnavailableProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var resourceType: String
        public var title: String
        public var type: String
        public var resourceId: String?
        public var status: Int64?

        public init(detail: String, resourceType: String, title: String, type: String, resourceId: String? = nil, status: Int64? = nil) {
            self.detail = detail
            self.resourceType = resourceType
            self.title = title
            self.type = type
            self.resourceId = resourceId
            self.status = status
        }
    }
}
