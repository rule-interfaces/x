public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostDraftsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetPostDraftsResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.GetPostDraftsResponse.Meta?

        public init(data: [X.GetPostDraftsResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.GetPostDraftsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetPostDraftsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int64?

        public init(nextToken: String? = nil, resultCount: Int64? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftClip: Hashable, Sendable, JSON.Coded {
        public var endSeconds: Int64
        public var postId: String
        public var startSeconds: Int64

        public init(endSeconds: Int64, postId: String, startSeconds: Int64) {
            self.endSeconds = endSeconds
            self.postId = postId
            self.startSeconds = startSeconds
        }
    }
}
