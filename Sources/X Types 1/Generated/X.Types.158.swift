public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowUserResponseData: Hashable, Sendable, JSON.Coded {
        public var following: Bool

        public init(following: Bool) {
            self.following = following
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikePostResponseData: Hashable, Sendable, JSON.Coded {
        public var liked: Bool

        public init(liked: Bool) {
            self.liked = liked
        }
    }
}
