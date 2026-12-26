public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostNoticeSchema: Hashable, Sendable, JSON.Coded {
        public var publicTweetNotice: X.PostNotice

        public init(publicTweetNotice: X.PostNotice) {
            self.publicTweetNotice = publicTweetNotice
        }
    }
}
