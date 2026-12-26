public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DmEventEntities: Hashable, Sendable, JSON.Coded {
        public var cashtags: [X.DmEventEntities.Cashtags]?
        public var hashtags: [X.DmEventEntities.Hashtags]?
        public var mentions: [X.DmEventEntities.Mentions]?
        public var urls: [X.DmEventEntities.Urls]?

        public init(
            cashtags: [X.DmEventEntities.Cashtags]? = nil,
            hashtags: [X.DmEventEntities.Hashtags]? = nil,
            mentions: [X.DmEventEntities.Mentions]? = nil,
            urls: [X.DmEventEntities.Urls]? = nil
        ) {
            self.cashtags = cashtags
            self.hashtags = hashtags
            self.mentions = mentions
            self.urls = urls
        }
    }
}

extension X.DmEventEntities {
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

extension X.DmEventEntities {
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

extension X.DmEventEntities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mentions: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var username: String
        public var id: String?

        public init(end: Int64, start: Int64, username: String, id: String? = nil) {
            self.end = end
            self.start = start
            self.username = username
            self.id = id
        }
    }
}

extension X.DmEventEntities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var url: String
        public var displayUrl: String?
        public var expandedUrl: String?

        public init(end: Int64, start: Int64, url: String, displayUrl: String? = nil, expandedUrl: String? = nil) {
            self.end = end
            self.start = start
            self.url = url
            self.displayUrl = displayUrl
            self.expandedUrl = expandedUrl
        }
    }
}
