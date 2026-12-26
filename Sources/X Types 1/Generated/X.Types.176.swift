public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedAuthenticationProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public let type: X.UnsupportedAuthenticationProblem.TypeValue
        public var providedAuthType: String?
        public var status: Int64?
        public var supportedAuthTypes: [String]?

        public init(detail: String, title: String, providedAuthType: String? = nil, status: Int64? = nil, supportedAuthTypes: [String]? = nil) {
            self.detail = detail
            self.title = title
            self.providedAuthType = providedAuthType
            self.status = status
            self.supportedAuthTypes = supportedAuthTypes
            self.type = .httpsApiXCom2ProblemsUnsupportedAuthentication
        }

        private init(detail: String, title: String, type: X.UnsupportedAuthenticationProblem.TypeValue, providedAuthType: String?, status: Int64?, supportedAuthTypes: [String]?) {
            self.detail = detail
            self.title = title
            self.type = type
            self.providedAuthType = providedAuthType
            self.status = status
            self.supportedAuthTypes = supportedAuthTypes
        }
    }
}

extension X.UnsupportedAuthenticationProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.UnsupportedAuthenticationProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsUnsupportedAuthentication = "https://api.x.com/2/problems/unsupported-authentication"
    }
}
