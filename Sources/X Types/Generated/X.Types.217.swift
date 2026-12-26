public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.UpdateRulesResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.UpdateRulesResponse.Meta?

        public init(data: [X.UpdateRulesResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.UpdateRulesResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.UpdateRulesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var sent: String?
        public var summary: JSON?

        public init(sent: String? = nil, summary: JSON? = nil) {
            self.sent = sent
            self.summary = summary
        }
    }
}
