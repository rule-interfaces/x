public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostPublicMetrics: Hashable, Sendable, JSON.Coded {
        public var bookmarkCount: Int64
        public var impressionCount: Int64
        public var likeCount: Int64
        public var quoteCount: Int64
        public var replyCount: Int64
        public var repostCount: Int64

        public init(bookmarkCount: Int64, impressionCount: Int64, likeCount: Int64, quoteCount: Int64, replyCount: Int64, repostCount: Int64) {
            self.bookmarkCount = bookmarkCount
            self.impressionCount = impressionCount
            self.likeCount = likeCount
            self.quoteCount = quoteCount
            self.replyCount = replyCount
            self.repostCount = repostCount
        }
    }
}
