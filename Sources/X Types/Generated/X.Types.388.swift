public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostDraftsResponseDataThread: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var media: X.GetPostDraftsResponseDataThreadMedia?
        public var quoteTweetId: String?

        public init(text: String, media: X.GetPostDraftsResponseDataThreadMedia? = nil, quoteTweetId: String? = nil) {
            self.text = text
            self.media = media
            self.quoteTweetId = quoteTweetId
        }
    }
}
