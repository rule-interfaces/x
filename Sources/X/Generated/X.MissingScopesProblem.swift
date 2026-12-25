public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingScopesProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var missingScopes: [String]
        public var title: String
        public var type: String
        public var status: Int64?

        public init(detail: String, missingScopes: [String], title: String, type: String, status: Int64? = nil) {
            self.detail = detail
            self.missingScopes = missingScopes
            self.title = title
            self.type = type
            self.status = status
        }
    }
}
