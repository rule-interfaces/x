public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEntities: Hashable, Sendable, JSON.Coded {
        public var cashtags: [X.PostEntities.Cashtags]?
        public var hashtags: [X.PostEntities.Hashtags]?
        public var mentions: [X.PostEntities.Mentions]?
        public var urls: [X.PostEntities.Urls]?

        public init(cashtags: [X.PostEntities.Cashtags]? = nil, hashtags: [X.PostEntities.Hashtags]? = nil, mentions: [X.PostEntities.Mentions]? = nil, urls: [X.PostEntities.Urls]? = nil) {
            self.cashtags = cashtags
            self.hashtags = hashtags
            self.mentions = mentions
            self.urls = urls
        }
    }
}

extension X.PostEntities.Urls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var url: String?
        public var width: Int64?

        public init(height: Int64? = nil, url: String? = nil, width: Int64? = nil) {
            self.height = height
            self.url = url
            self.width = width
        }
    }
}

extension X.PostEntities {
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

extension X.PostEntities {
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

extension X.PostEntities {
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

extension X.PostEntities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var description: String?
        public var displayUrl: String?
        public var expandedUrl: String?
        public var images: [X.PostEntities.Urls.Images]?
        public var mediaKey: String?
        public var status: Int64?
        public var title: String?
        public var unwoundUrl: String?
        public var url: String?

        public init(
            end: Int64,
            start: Int64,
            description: String? = nil,
            displayUrl: String? = nil,
            expandedUrl: String? = nil,
            images: [X.PostEntities.Urls.Images]? = nil,
            mediaKey: String? = nil,
            status: Int64? = nil,
            title: String? = nil,
            unwoundUrl: String? = nil,
            url: String? = nil
        ) {
            self.end = end
            self.start = start
            self.description = description
            self.displayUrl = displayUrl
            self.expandedUrl = expandedUrl
            self.images = images
            self.mediaKey = mediaKey
            self.status = status
            self.title = title
            self.unwoundUrl = unwoundUrl
            self.url = url
        }
    }
}
