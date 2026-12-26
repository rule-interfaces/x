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

extension XContracts1.Broadcasts.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mutes: Mutes.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders, X.GetChatMutedUsersResponse>
            func create(
                _ request: XContracts1.Broadcasts.Chat.Mutes.Request.CreateRequest
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders, X.MuteChatUserResponse>
            func delete(
                userId: String,
                _ query: XContracts1.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders, X.UnmuteChatUserResponse>
            func create(
                id: String,
                _ request: XContracts1.Broadcasts.Chat.Mutes.Request.CreateId
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders, X.MuteBroadcastChatUserResponse>
            func delete(id: String, userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders, X.UnmuteBroadcastChatUserResponse>
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes: HTTP.Interface {}

extension XContracts1.Broadcasts.Chat.Mutes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/chat/mutes"
        HTTP.Query.form(XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatMutedUsersResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatMutedUsersResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/chat/mutes"
        HTTP.Body.json(XContracts1.Broadcasts.Chat.Mutes.Request.CreateRequest.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders>, HTTP.Reply.JSON<X.MuteChatUserResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders.self), HTTP.Reply.JSON(X.MuteChatUserResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.DeleteUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts/chat/mutes"
        \.userId
        HTTP.Query.form(XContracts1.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders>, HTTP.Reply.JSON<X.UnmuteChatUserResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders.self), HTTP.Reply.JSON(X.UnmuteChatUserResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.CreateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "chat/mutes"
        HTTP.Body.json(XContracts1.Broadcasts.Chat.Mutes.Request.CreateId.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders>, HTTP.Reply.JSON<X.MuteBroadcastChatUserResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders.self), HTTP.Reply.JSON(X.MuteBroadcastChatUserResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.DeleteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
        "chat/mutes"
        \.userId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders>, HTTP.Reply.JSON<X.UnmuteBroadcastChatUserResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders.self), HTTP.Reply.JSON(X.UnmuteBroadcastChatUserResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Mutes {
    public enum Request {}
}

extension XContracts1.Broadcasts.Chat.Mutes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("broadcast_chat_mute.fields")
        public var broadcastChatMuteFields: X.Joined<String>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            broadcastChatMuteFields: X.Joined<String>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastChatMuteFields = broadcastChatMuteFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var broadcastId: String?
        public var endAtMs: String?
        public var hostId: String?
        public var messageId: String?

        public init(userId: String, broadcastId: String? = nil, endAtMs: String? = nil, hostId: String? = nil, messageId: String? = nil) {
            self.userId = userId
            self.broadcastId = broadcastId
            self.endAtMs = endAtMs
            self.hostId = hostId
            self.messageId = messageId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteUserIdQuery: Hashable, Sendable, Form.Coded {
        public var broadcastId: String?
        public var hostId: String?

        public init(broadcastId: String? = nil, hostId: String? = nil) {
            self.broadcastId = broadcastId
            self.hostId = hostId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateId: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var endAtMs: String?
        public var messageId: String?

        public init(userId: String, endAtMs: String? = nil, messageId: String? = nil) {
            self.userId = userId
            self.endAtMs = endAtMs
            self.messageId = messageId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply {
    public struct CreateRequestHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply {
    public struct DeleteUserIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply {
    public struct CreateIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply {
    public struct DeleteIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery {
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

extension XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders {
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

extension XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders {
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

extension XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders {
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

extension XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders {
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

extension XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders {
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
