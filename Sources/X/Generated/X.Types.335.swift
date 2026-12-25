public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinListResponseData: Hashable, Sendable, JSON.Coded {
        public var pinned: Bool

        public init(pinned: Bool) {
            self.pinned = pinned
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnpinListResponseData: Hashable, Sendable, JSON.Coded {
        public var pinned: Bool

        public init(pinned: Bool) {
            self.pinned = pinned
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepostPostResponseData: Hashable, Sendable, JSON.Coded {
        public var restId: String
        public var retweeted: Bool

        public init(restId: String, retweeted: Bool) {
            self.restId = restId
            self.retweeted = retweeted
        }
    }
}
