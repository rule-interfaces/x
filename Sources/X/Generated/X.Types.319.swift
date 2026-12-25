public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRulesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var tag: String?
        public var value: String?

        public init(id: String? = nil, tag: String? = nil, value: String? = nil) {
            self.id = id
            self.tag = tag
            self.value = value
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var tag: String?
        public var value: String?

        public init(id: String? = nil, tag: String? = nil, value: String? = nil) {
            self.id = id
            self.tag = tag
            self.value = value
        }
    }
}
