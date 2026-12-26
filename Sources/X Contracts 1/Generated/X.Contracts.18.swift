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

extension XContracts1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var moderators: XContracts1.Broadcasts.Chat.Moderators { get }
            var mutes: XContracts1.Broadcasts.Chat.Mutes { get }
            func get(
                id: String,
                _ query: XContracts1.Broadcasts.Chat.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.GetHeaders, X.GetBroadcastChatResponse>
            func create(
                id: String,
                _ request: XContracts1.Broadcasts.Chat.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.CreateHeaders, X.SendBroadcastChatResponse>
            func delete(id: String, messageId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.DeleteHeaders, X.DeleteBroadcastChatMessageResponse>
        }
    }
}

extension XContracts1.Broadcasts.Chat: HTTP.Interface {}

extension XContracts1.Broadcasts.Chat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        "chat"
        HTTP.Query.form(XContracts1.Broadcasts.Chat.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetBroadcastChatResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetBroadcastChatResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "chat"
        HTTP.Body.json(XContracts1.Broadcasts.Chat.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Reply.CreateHeaders>, HTTP.Reply.JSON<X.SendBroadcastChatResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.SendBroadcastChatResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
        "chat"
        \.messageId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteBroadcastChatMessageResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteBroadcastChatMessageResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat {
    public enum Request {}
}

extension XContracts1.Broadcasts.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("broadcast_chat_message.fields")
        public var broadcastChatMessageFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            broadcastChatMessageFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastChatMessageFields = broadcastChatMessageFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension XContracts1.Broadcasts.Chat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var relaySource: String?
        public var relayUser: String?
        public var replyTo: String?

        public init(text: String, relaySource: String? = nil, relayUser: String? = nil, replyTo: String? = nil) {
            self.text = text
            self.relaySource = relaySource
            self.relayUser = relayUser
            self.replyTo = replyTo
        }
    }
}

extension XContracts1.Broadcasts.Chat {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Chat.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Request.GetQuery {
    public enum BroadcastChatMessageFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorName = "author_name"
        case authorUsername = "author_username"
        case broadcastId = "broadcast_id"
        case createdAtMs = "created_at_ms"
        case id
        case relaySource = "relay_source"
        case relayUser = "relay_user"
        case replyTo = "reply_to"
        case text
    }
}

extension XContracts1.Broadcasts.Chat.Request.GetQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case activeFollowerCount = "active_follower_count"
        case confirmedEmail = "confirmed_email"
        case connectionStatus = "connection_status"
        case createdAt = "created_at"
        case description
        case entities
        case id
        case isIdentityVerified = "is_identity_verified"
        case location
        case name
        case orgOnly = "org_only"
        case parody
        case profileBannerUrl = "profile_banner_url"
        case profileImageUrl = "profile_image_url"
        case protected
        case publicMetrics = "public_metrics"
        case receivesYourChat = "receives_your_chat"
        case receivesYourDm = "receives_your_dm"
        case subscriberCount = "subscriber_count"
        case subscribesToYou = "subscribes_to_you"
        case subscription
        case subscriptionType = "subscription_type"
        case url
        case username
        case verified
        case verifiedFollowersCount = "verified_followers_count"
        case verifiedType = "verified_type"
        case withheld
    }
}

extension XContracts1.Broadcasts.Chat.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Reply.GetHeaders {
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

extension XContracts1.Broadcasts.Chat.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Reply.CreateHeaders {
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

extension XContracts1.Broadcasts.Chat.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Reply.DeleteHeaders {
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
