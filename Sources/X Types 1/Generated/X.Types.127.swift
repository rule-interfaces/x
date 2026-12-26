public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct News: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var clusterPostsResults: [X.News.ClusterPostsResults]?
        public var contexts: JSON?
        public var disclaimer: String?
        public var hook: String?
        public var id: String?
        public var keywords: JSON?
        public var name: String?
        public var summary: String?
        public var updatedAt: String?

        public init(
            category: String? = nil,
            clusterPostsResults: [X.News.ClusterPostsResults]? = nil,
            contexts: JSON? = nil,
            disclaimer: String? = nil,
            hook: String? = nil,
            id: String? = nil,
            keywords: JSON? = nil,
            name: String? = nil,
            summary: String? = nil,
            updatedAt: String? = nil
        ) {
            self.category = category
            self.clusterPostsResults = clusterPostsResults
            self.contexts = contexts
            self.disclaimer = disclaimer
            self.hook = hook
            self.id = id
            self.keywords = keywords
            self.name = name
            self.summary = summary
            self.updatedAt = updatedAt
        }
    }
}

extension X.News {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterPostsResults: Hashable, Sendable, JSON.Coded {
        public var postId: String

        public init(postId: String) {
            self.postId = postId
        }
    }
}
