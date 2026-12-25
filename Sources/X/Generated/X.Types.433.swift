public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSubscription: Hashable, Sendable, JSON.Coded {
        public var subscribesToYou: Bool

        public init(subscribesToYou: Bool) {
            self.subscribesToYou = subscribesToYou
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserWithheld: Hashable, Sendable, JSON.Coded {
        public var countryCodes: [String]?
        public var scope: String?

        public init(countryCodes: [String]? = nil, scope: String? = nil) {
            self.countryCodes = countryCodes
            self.scope = scope
        }
    }
}
