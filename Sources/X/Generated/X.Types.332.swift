public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUserBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowListResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}
