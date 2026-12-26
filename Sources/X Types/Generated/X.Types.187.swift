public import JSON
public import JSON_Macros
public import X_Types_1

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
