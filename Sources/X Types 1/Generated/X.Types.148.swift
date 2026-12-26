public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HidePostsReplyResponseData: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?

        public init(hidden: Bool? = nil) {
            self.hidden = hidden
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String
        public var editHistoryPostIds: [String]?

        public init(id: String, text: String, editHistoryPostIds: [String]? = nil) {
            self.id = id
            self.text = text
            self.editHistoryPostIds = editHistoryPostIds
        }
    }
}
