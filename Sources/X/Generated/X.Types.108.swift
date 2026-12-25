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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftMedia: Hashable, Sendable, JSON.Coded {
        public var mediaIds: [String]
        public var callToActions: X.CreatePostDraftMediaCallToActions?
        public var description: String?
        public var embeddable: Bool?
        public var previewMediaId: String?
        public var taggedUserIds: [String]?
        public var title: String?

        public init(
            mediaIds: [String],
            callToActions: X.CreatePostDraftMediaCallToActions? = nil,
            description: String? = nil,
            embeddable: Bool? = nil,
            previewMediaId: String? = nil,
            taggedUserIds: [String]? = nil,
            title: String? = nil
        ) {
            self.mediaIds = mediaIds
            self.callToActions = callToActions
            self.description = description
            self.embeddable = embeddable
            self.previewMediaId = previewMediaId
            self.taggedUserIds = taggedUserIds
            self.title = title
        }
    }
}
