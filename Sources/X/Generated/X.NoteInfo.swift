public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteInfo: Hashable, Sendable, JSON.Coded {
        public var classification: String?
        public var misleadingTags: [String]?
        public var postId: String?
        public var ratingStatus: String?
        public var text: String?
        public var trustworthySources: Bool?

        public init(classification: String? = nil, misleadingTags: [String]? = nil, postId: String? = nil, ratingStatus: String? = nil, text: String? = nil, trustworthySources: Bool? = nil) {
            self.classification = classification
            self.misleadingTags = misleadingTags
            self.postId = postId
            self.ratingStatus = ratingStatus
            self.text = text
            self.trustworthySources = trustworthySources
        }
    }
}
