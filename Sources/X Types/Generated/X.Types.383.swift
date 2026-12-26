public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserEntities: Hashable, Sendable, JSON.Coded {
        public var description: X.UserEntities.Description?
        public var url: X.UserEntities.Url?

        public init(description: X.UserEntities.Description? = nil, url: X.UserEntities.Url? = nil) {
            self.description = description
            self.url = url
        }
    }
}

extension X.UserEntities.Description.Urls {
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

extension X.UserEntities.Description {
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

extension X.UserEntities.Description {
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

extension X.UserEntities.Description {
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

extension X.UserEntities.Description {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var url: String
        public var description: String?
        public var displayUrl: String?
        public var expandedUrl: String?
        public var images: [X.UserEntities.Description.Urls.Images]?
        public var mediaKey: String?
        public var status: Int64?
        public var title: String?
        public var unwoundUrl: String?

        public init(
            end: Int64,
            start: Int64,
            url: String,
            description: String? = nil,
            displayUrl: String? = nil,
            expandedUrl: String? = nil,
            images: [X.UserEntities.Description.Urls.Images]? = nil,
            mediaKey: String? = nil,
            status: Int64? = nil,
            title: String? = nil,
            unwoundUrl: String? = nil
        ) {
            self.end = end
            self.start = start
            self.url = url
            self.description = description
            self.displayUrl = displayUrl
            self.expandedUrl = expandedUrl
            self.images = images
            self.mediaKey = mediaKey
            self.status = status
            self.title = title
            self.unwoundUrl = unwoundUrl
        }
    }
}

extension X.UserEntities.Url.Urls {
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

extension X.UserEntities.Url {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var url: String
        public var description: String?
        public var displayUrl: String?
        public var expandedUrl: String?
        public var images: [X.UserEntities.Url.Urls.Images]?
        public var mediaKey: String?
        public var status: Int64?
        public var title: String?
        public var unwoundUrl: String?

        public init(
            end: Int64,
            start: Int64,
            url: String,
            description: String? = nil,
            displayUrl: String? = nil,
            expandedUrl: String? = nil,
            images: [X.UserEntities.Url.Urls.Images]? = nil,
            mediaKey: String? = nil,
            status: Int64? = nil,
            title: String? = nil,
            unwoundUrl: String? = nil
        ) {
            self.end = end
            self.start = start
            self.url = url
            self.description = description
            self.displayUrl = displayUrl
            self.expandedUrl = expandedUrl
            self.images = images
            self.mediaKey = mediaKey
            self.status = status
            self.title = title
            self.unwoundUrl = unwoundUrl
        }
    }
}

extension X.UserEntities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Description: Hashable, Sendable, JSON.Coded {
        public var cashtags: [X.UserEntities.Description.Cashtags]?
        public var hashtags: [X.UserEntities.Description.Hashtags]?
        public var mentions: [X.UserEntities.Description.Mentions]?
        public var urls: [X.UserEntities.Description.Urls]?

        public init(
            cashtags: [X.UserEntities.Description.Cashtags]? = nil,
            hashtags: [X.UserEntities.Description.Hashtags]? = nil,
            mentions: [X.UserEntities.Description.Mentions]? = nil,
            urls: [X.UserEntities.Description.Urls]? = nil
        ) {
            self.cashtags = cashtags
            self.hashtags = hashtags
            self.mentions = mentions
            self.urls = urls
        }
    }
}

extension X.UserEntities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Url: Hashable, Sendable, JSON.Coded {
        public var urls: [X.UserEntities.Url.Urls]?

        public init(urls: [X.UserEntities.Url.Urls]? = nil) {
            self.urls = urls
        }
    }
}
