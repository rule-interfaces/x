public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftEditOptions: Hashable, Sendable, JSON.Coded {
        public var previousPostId: String

        public init(previousPostId: String) {
            self.previousPostId = previousPostId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftGeo: Hashable, Sendable, JSON.Coded {
        public var placeId: String

        public init(placeId: String) {
            self.placeId = placeId
        }
    }
}
