public import JSON
public import JSON_Macros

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
