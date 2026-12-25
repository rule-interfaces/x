public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowListResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowUserResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool
        public var pendingFollow: Bool

        public init(following: Bool, pendingFollow: Bool) {
            self.following = following
            self.pendingFollow = pendingFollow
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowUserResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}
