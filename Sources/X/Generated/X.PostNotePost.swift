public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostNotePost: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var entities: X.PostNotePost.Entities?

        public init(text: String, entities: X.PostNotePost.Entities? = nil) {
            self.text = text
            self.entities = entities
        }
    }
}

extension X.PostNotePost.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cashtags: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var tag: String

        public init(end: Int64, start: Int64, tag: String) {
            self.end = end
            self.start = start
            self.tag = tag
        }
    }
}

extension X.PostNotePost.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hashtags: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var tag: String

        public init(end: Int64, start: Int64, tag: String) {
            self.end = end
            self.start = start
            self.tag = tag
        }
    }
}

extension X.PostNotePost.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mentions: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var id: String?
        public var username: String?

        public init(end: Int64, start: Int64, id: String? = nil, username: String? = nil) {
            self.end = end
            self.start = start
            self.id = id
            self.username = username
        }
    }
}

extension X.PostNotePost.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var displayUrl: String?
        public var expandedUrl: String?
        public var url: String?

        public init(end: Int64, start: Int64, displayUrl: String? = nil, expandedUrl: String? = nil, url: String? = nil) {
            self.end = end
            self.start = start
            self.displayUrl = displayUrl
            self.expandedUrl = expandedUrl
            self.url = url
        }
    }
}

extension X.PostNotePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var cashtags: [X.PostNotePost.Entities.Cashtags]?
        public var hashtags: [X.PostNotePost.Entities.Hashtags]?
        public var mentions: [X.PostNotePost.Entities.Mentions]?
        public var urls: [X.PostNotePost.Entities.Urls]?

        public init(
            cashtags: [X.PostNotePost.Entities.Cashtags]? = nil,
            hashtags: [X.PostNotePost.Entities.Hashtags]? = nil,
            mentions: [X.PostNotePost.Entities.Mentions]? = nil,
            urls: [X.PostNotePost.Entities.Urls]? = nil
        ) {
            self.cashtags = cashtags
            self.hashtags = hashtags
            self.mentions = mentions
            self.urls = urls
        }
    }
}
