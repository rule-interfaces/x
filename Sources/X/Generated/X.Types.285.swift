public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateListsResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteListsResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPostToAmplifyProgramsResponseData: Hashable, Sendable, JSON.Coded {
        public var added: Bool

        public init(added: Bool) {
            self.added = added
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAmplifyProgramPostsResponseData: Hashable, Sendable, JSON.Coded {
        public var addedAt: String
        public var postId: String
        public var promotionEndsAt: String?

        public init(addedAt: String, postId: String, promotionEndsAt: String? = nil) {
            self.addedAt = addedAt
            self.postId = postId
            self.promotionEndsAt = promotionEndsAt
        }
    }
}
