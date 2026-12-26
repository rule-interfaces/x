public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaSubtitlesSubtitles: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var id: String?
        public var languageCode: String?

        public init(displayName: String? = nil, id: String? = nil, languageCode: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.languageCode = languageCode
        }
    }
}
