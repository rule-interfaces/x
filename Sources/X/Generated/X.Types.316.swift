public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsCountsAllResponseData: Hashable, Sendable, JSON.Coded {
        public var end: String
        public var postCount: Int64
        public var start: String

        public init(end: String, postCount: Int64, start: String) {
            self.end = end
            self.postCount = postCount
            self.start = start
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsCountsRecentResponseData: Hashable, Sendable, JSON.Coded {
        public var end: String
        public var postCount: Int64
        public var start: String

        public init(end: String, postCount: Int64, start: String) {
            self.end = end
            self.postCount = postCount
            self.start = start
        }
    }
}
