public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowListResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowListResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}
