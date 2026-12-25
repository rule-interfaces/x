public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateMediaMetadataResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateMediaMetadataResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaSubtitlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateMediaSubtitlesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateMediaSubtitlesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
