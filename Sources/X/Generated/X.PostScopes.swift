public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostScopes: Hashable, Sendable, JSON.Coded {
        public var followers: Bool

        public init(followers: Bool) {
            self.followers = followers
        }
    }
}
