public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceUnavailableProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var resourceType: String
        public var title: String
        public let type: X.ResourceUnavailableProblem.TypeValue
        public var resourceId: String?
        public var status: Int64?

        public init(detail: String, resourceType: String, title: String, resourceId: String? = nil, status: Int64? = nil) {
            self.detail = detail
            self.resourceType = resourceType
            self.title = title
            self.resourceId = resourceId
            self.status = status
            self.type = .httpsApiXCom2ProblemsResourceUnavailable
        }

        private init(detail: String, resourceType: String, title: String, type: X.ResourceUnavailableProblem.TypeValue, resourceId: String?, status: Int64?) {
            self.detail = detail
            self.resourceType = resourceType
            self.title = title
            self.type = type
            self.resourceId = resourceId
            self.status = status
        }
    }
}

extension X.ResourceUnavailableProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.ResourceUnavailableProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsResourceUnavailable = "https://api.x.com/2/problems/resource-unavailable"
    }
}
