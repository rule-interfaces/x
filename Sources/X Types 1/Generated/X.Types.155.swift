public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockUsersDmsResponseData: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool

        public init(blocked: Bool) {
            self.blocked = blocked
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnblockUsersDmsResponseData: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool

        public init(blocked: Bool) {
            self.blocked = blocked
        }
    }
}
