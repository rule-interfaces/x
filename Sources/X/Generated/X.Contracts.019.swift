import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Broadcasts: Broadcasts.Interface, Sendable {
        public protocol Interface {
            var categories: X.API.Broadcasts.Categories { get }
            var chat: X.API.Broadcasts.Chat { get }
            var scheduled: X.API.Broadcasts.Scheduled { get }
            var cohosts: X.API.Broadcasts.Cohosts { get }
            var state: X.API.Broadcasts.State { get }
            func get(_ query: X.API.Broadcasts.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Reply.GetQueryHeaders, X.ListBroadcastsResponse>
            func create(_ request: X.API.Broadcasts.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Reply.CreateHeaders, X.CreateBroadcastResponse>
            func get(id: String, _ query: X.API.Broadcasts.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Reply.GetIdHeaders, X.GetBroadcastResponse>
            func replace(id: String, _ request: X.API.Broadcasts.Request.Replace) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Reply.ReplaceHeaders, X.UpdateBroadcastResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Reply.DeleteHeaders, X.DeleteBroadcastResponse>
        }
    }
}

extension X.API.Broadcasts: HTTP.Interface {}

extension X.API.Broadcasts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        HTTP.Query.form(X.API.Broadcasts.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.ListBroadcastsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.ListBroadcastsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        HTTP.Body.json(X.API.Broadcasts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        HTTP.Query.form(X.API.Broadcasts.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        HTTP.Body.json(X.API.Broadcasts.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts {
    public enum Request {}
}

extension X.API.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>?
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("broadcast.fields")
        public var broadcastFields: X.Joined<X.API.Broadcasts.Request.GetQueryQuery.BroadcastFields>?

        public init(ids: X.Joined<String>? = nil, maxResults: Int64? = nil, paginationToken: String? = nil, broadcastFields: X.Joined<X.API.Broadcasts.Request.GetQueryQuery.BroadcastFields>? = nil) {
            self.ids = ids
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastFields = broadcastFields
        }
    }
}

extension X.API.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sourceId: String
        public var additionalSourceIds: [String]?
        public var chatOption: Int64?
        public var liveCategoryId: String?
        public var locale: String?
        public var shouldNotTweet: Bool?
        public var title: String?

        public init(
            sourceId: String,
            additionalSourceIds: [String]? = nil,
            chatOption: Int64? = nil,
            liveCategoryId: String? = nil,
            locale: String? = nil,
            shouldNotTweet: Bool? = nil,
            title: String? = nil
        ) {
            self.sourceId = sourceId
            self.additionalSourceIds = additionalSourceIds
            self.chatOption = chatOption
            self.liveCategoryId = liveCategoryId
            self.locale = locale
            self.shouldNotTweet = shouldNotTweet
            self.title = title
        }
    }
}

extension X.API.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("broadcast.fields")
        public var broadcastFields: X.Joined<X.API.Broadcasts.Request.GetIdQuery.BroadcastFields>?

        public init(broadcastFields: X.Joined<X.API.Broadcasts.Request.GetIdQuery.BroadcastFields>? = nil) {
            self.broadcastFields = broadcastFields
        }
    }
}

extension X.API.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var chatOption: Int64?
        public var liveCategoryId: String?
        public var title: String?

        public init(chatOption: Int64? = nil, liveCategoryId: String? = nil, title: String? = nil) {
            self.chatOption = chatOption
            self.liveCategoryId = liveCategoryId
            self.title = title
        }
    }
}

extension X.API.Broadcasts {
    public enum Reply {}
}

extension X.API.Broadcasts.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Broadcasts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Broadcasts.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Broadcasts.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Broadcasts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Broadcasts.Request.GetQueryQuery {
    public enum BroadcastFields: String, Hashable, Sendable, Form.Coded {
        case availableForReplay = "available_for_replay"
        case broadcastId = "broadcast_id"
        case chatOption = "chat_option"
        case createdAtMs = "created_at_ms"
        case endMs = "end_ms"
        case height
        case id
        case imageUrl = "image_url"
        case imageUrlMedium = "image_url_medium"
        case imageUrlSmall = "image_url_small"
        case isHighLatency = "is_high_latency"
        case language
        case liveCategoryId = "live_category_id"
        case mediaKey = "media_key"
        case scheduledEndMs = "scheduled_end_ms"
        case scheduledStartMs = "scheduled_start_ms"
        case shareUrl = "share_url"
        case sourceId = "source_id"
        case startMs = "start_ms"
        case state
        case title
        case totalWatched = "total_watched"
        case totalWatching = "total_watching"
        case tweetId = "tweet_id"
        case twitterUserId = "twitter_user_id"
        case updatedAtMs = "updated_at_ms"
        case width
    }
}

extension X.API.Broadcasts.Request.GetIdQuery {
    public enum BroadcastFields: String, Hashable, Sendable, Form.Coded {
        case availableForReplay = "available_for_replay"
        case broadcastId = "broadcast_id"
        case chatOption = "chat_option"
        case createdAtMs = "created_at_ms"
        case endMs = "end_ms"
        case height
        case id
        case imageUrl = "image_url"
        case imageUrlMedium = "image_url_medium"
        case imageUrlSmall = "image_url_small"
        case isHighLatency = "is_high_latency"
        case language
        case liveCategoryId = "live_category_id"
        case mediaKey = "media_key"
        case scheduledEndMs = "scheduled_end_ms"
        case scheduledStartMs = "scheduled_start_ms"
        case shareUrl = "share_url"
        case sourceId = "source_id"
        case startMs = "start_ms"
        case state
        case title
        case totalWatched = "total_watched"
        case totalWatching = "total_watching"
        case tweetId = "tweet_id"
        case twitterUserId = "twitter_user_id"
        case updatedAtMs = "updated_at_ms"
        case width
    }
}
