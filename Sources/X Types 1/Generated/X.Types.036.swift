public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticlePublishResponseData: Hashable, Sendable, JSON.Coded {
        public var postId: String

        public init(postId: String) {
            self.postId = postId
        }
    }
}
