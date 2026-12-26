public import JSON
public import JSON_Macros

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
