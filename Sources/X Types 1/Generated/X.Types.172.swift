public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisallowedResourceProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public let type: X.DisallowedResourceProblem.TypeValue
        public var resourceId: String?
        public var resourceType: String?
        public var section: String?
        public var status: Int64?

        public init(detail: String, title: String, resourceId: String? = nil, resourceType: String? = nil, section: String? = nil, status: Int64? = nil) {
            self.detail = detail
            self.title = title
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.section = section
            self.status = status
            self.type = .httpsApiXCom2ProblemsDisallowedResource
        }

        private init(detail: String, title: String, type: X.DisallowedResourceProblem.TypeValue, resourceId: String?, resourceType: String?, section: String?, status: Int64?) {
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

extension X.DisallowedResourceProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.DisallowedResourceProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsDisallowedResource = "https://api.x.com/2/problems/disallowed-resource"
    }
}
