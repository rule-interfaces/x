public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUnviewableSchema: Hashable, Sendable, JSON.Coded {
        public var publicTweetUnviewable: X.PostUnviewable

        public init(publicTweetUnviewable: X.PostUnviewable) {
            self.publicTweetUnviewable = publicTweetUnviewable
        }
    }
}
