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
public import X_Types
public import X_Types_1

extension XContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Broadcasts: Broadcasts.Interface, Sendable {
        public protocol Interface {
            var categories: XContracts1.Broadcasts.Categories { get }
            var chat: XContracts1.Broadcasts.Chat { get }
            var scheduled: XContracts1.Broadcasts.Scheduled { get }
            var cohosts: XContracts1.Broadcasts.Cohosts { get }
            var state: XContracts1.Broadcasts.State { get }
            func get(_ query: XContracts1.Broadcasts.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.GetQueryHeaders, X.ListBroadcastsResponse>
            func create(_ request: XContracts1.Broadcasts.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.CreateHeaders, X.CreateBroadcastResponse>
            func get(id: String, _ query: XContracts1.Broadcasts.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.GetIdHeaders, X.GetBroadcastResponse>
            func replace(
                id: String,
                _ request: XContracts1.Broadcasts.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.ReplaceHeaders, X.UpdateBroadcastResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.DeleteHeaders, X.DeleteBroadcastResponse>
        }
    }
}

extension XContracts1.Broadcasts: HTTP.Interface {}

extension XContracts1.Broadcasts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        HTTP.Query.form(XContracts1.Broadcasts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.ListBroadcastsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.ListBroadcastsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        HTTP.Body.json(XContracts1.Broadcasts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        HTTP.Query.form(XContracts1.Broadcasts.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        HTTP.Body.json(XContracts1.Broadcasts.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts {
    public enum Request {}
}

extension XContracts1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>?
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("broadcast.fields")
        public var broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetQuery.BroadcastFields>?

        public init(ids: X.Joined<String>? = nil, maxResults: Int32? = nil, paginationToken: String? = nil, broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetQuery.BroadcastFields>? = nil) {
            self.ids = ids
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastFields = broadcastFields
        }
    }
}

extension XContracts1.Broadcasts.Request {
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

extension XContracts1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("broadcast.fields")
        public var broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetIdQuery.BroadcastFields>?

        public init(broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetIdQuery.BroadcastFields>? = nil) {
            self.broadcastFields = broadcastFields
        }
    }
}

extension XContracts1.Broadcasts.Request {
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

extension XContracts1.Broadcasts {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Request.GetQuery.BroadcastFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Request.GetQuery {
    public enum BroadcastFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension XContracts1.Broadcasts.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Reply.GetQueryHeaders {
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

extension XContracts1.Broadcasts.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Reply.CreateHeaders {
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

extension XContracts1.Broadcasts.Request.GetIdQuery.BroadcastFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Request.GetIdQuery {
    public enum BroadcastFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension XContracts1.Broadcasts.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Reply.GetIdHeaders {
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

extension XContracts1.Broadcasts.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Reply.ReplaceHeaders {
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

extension XContracts1.Broadcasts.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Reply.DeleteHeaders {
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
