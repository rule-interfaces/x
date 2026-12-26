public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlikePostResponseData: Hashable, Sendable, JSON.Coded {
        public var liked: Bool

        public init(liked: Bool) {
            self.liked = liked
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muting: Bool

        public init(muting: Bool) {
            self.muting = muting
        }
    }
}
