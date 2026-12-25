public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsClip: Hashable, Sendable, JSON.Coded {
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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsEditOptions: Hashable, Sendable, JSON.Coded {
        public var previousPostId: String

        public init(previousPostId: String) {
            self.previousPostId = previousPostId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsGeo: Hashable, Sendable, JSON.Coded {
        public var placeId: String

        public init(placeId: String) {
            self.placeId = placeId
        }
    }
}
