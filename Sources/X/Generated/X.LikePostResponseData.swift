public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikePostResponseData: Hashable, Sendable, JSON.Coded {
        public var liked: Bool

        public init(liked: Bool) {
            self.liked = liked
        }
    }
}
