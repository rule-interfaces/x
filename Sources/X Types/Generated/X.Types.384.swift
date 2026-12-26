public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPublicMetrics: Hashable, Sendable, JSON.Coded {
        public var followersCount: Int64
        public var followingCount: Int64
        public var listedCount: Int64
        public var postCount: Int64
        public var likeCount: Int64?
        public var mediaCount: Int64?

        public init(followersCount: Int64, followingCount: Int64, listedCount: Int64, postCount: Int64, likeCount: Int64? = nil, mediaCount: Int64? = nil) {
            self.followersCount = followersCount
            self.followingCount = followingCount
            self.listedCount = listedCount
            self.postCount = postCount
            self.likeCount = likeCount
            self.mediaCount = mediaCount
        }
    }
}
