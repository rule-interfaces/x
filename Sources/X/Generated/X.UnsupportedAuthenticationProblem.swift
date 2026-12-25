public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedAuthenticationProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public var type: String
        public var providedAuthType: String?
        public var status: Int64?
        public var supportedAuthTypes: [String]?

        public init(detail: String, title: String, type: String, providedAuthType: String? = nil, status: Int64? = nil, supportedAuthTypes: [String]? = nil) {
            self.detail = detail
            self.title = title
            self.type = type
            self.providedAuthType = providedAuthType
            self.status = status
            self.supportedAuthTypes = supportedAuthTypes
        }
    }
}
