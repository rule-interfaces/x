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

extension X.API.Broadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var moderators: X.API.Broadcasts.Chat.Moderators { get }
            var mutes: X.API.Broadcasts.Chat.Mutes { get }
            func get(id: String, _ query: X.API.Broadcasts.Chat.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Chat.Reply.GetHeaders, X.GetBroadcastChatResponse>
            func create(
                id: String,
                _ request: X.API.Broadcasts.Chat.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Chat.Reply.CreateHeaders, X.SendBroadcastChatResponse>
            func delete(id: String, messageId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Broadcasts.Chat.Reply.DeleteHeaders, X.DeleteBroadcastChatMessageResponse>
        }
    }
}

extension X.API.Broadcasts.Chat: HTTP.Interface {}

extension X.API.Broadcasts.Chat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        "chat"
        HTTP.Query.form(X.API.Broadcasts.Chat.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Chat.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetBroadcastChatResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Chat.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetBroadcastChatResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Chat.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "chat"
        HTTP.Body.json(X.API.Broadcasts.Chat.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Chat.Reply.CreateHeaders>, HTTP.Reply.JSON<X.SendBroadcastChatResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Chat.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.SendBroadcastChatResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Chat.Delete: HTTP.Operation {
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
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Broadcasts.Chat.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteBroadcastChatMessageResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Broadcasts.Chat.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteBroadcastChatMessageResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Broadcasts.Chat {
    public enum Request {}
}

extension X.API.Broadcasts.Chat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("broadcast_chat_message.fields")
        public var broadcastChatMessageFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            broadcastChatMessageFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastChatMessageFields = broadcastChatMessageFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension X.API.Broadcasts.Chat.Request {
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

extension X.API.Broadcasts.Chat {
    public enum Reply {}
}

extension X.API.Broadcasts.Chat.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Broadcasts.Chat.Reply {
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

extension X.API.Broadcasts.Chat.Reply {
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

extension X.API.Broadcasts.Chat.Request.GetQuery {
    public enum BroadcastChatMessageFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Broadcasts.Chat.Request.GetQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded {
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
