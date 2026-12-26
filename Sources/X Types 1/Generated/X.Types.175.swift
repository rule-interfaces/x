public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingScopesProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var missingScopes: [String]
        public var title: String
        public let type: X.MissingScopesProblem.TypeValue
        public var status: Int64?

        public init(detail: String, missingScopes: [String], title: String, status: Int64? = nil) {
            self.detail = detail
            self.missingScopes = missingScopes
            self.title = title
            self.status = status
            self.type = .httpsApiXCom2ProblemsMissingScopes
        }

        private init(detail: String, missingScopes: [String], title: String, type: X.MissingScopesProblem.TypeValue, status: Int64?) {
            self.detail = detail
            self.missingScopes = missingScopes
            self.title = title
            self.type = type
            self.status = status
        }
    }
}

extension X.MissingScopesProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.MissingScopesProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsMissingScopes = "https://api.x.com/2/problems/missing-scopes"
    }
}
