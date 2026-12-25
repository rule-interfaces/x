import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Broadcasts.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mutes: Mutes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Broadcasts.Chat.Mutes.Request.GetQuery) async throws(X.Failure) -> X.GetChatMutedUsersResponse
            func create(_ request: X.API.Broadcasts.Chat.Mutes.Request.CreateRequest) async throws(X.Failure) -> X.MuteChatUserResponse
            func delete(userId: String, _ query: X.API.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery) async throws(X.Failure) -> X.UnmuteChatUserResponse
            func create(id: String, _ request: X.API.Broadcasts.Chat.Mutes.Request.CreateId) async throws(X.Failure) -> X.MuteBroadcastChatUserResponse
            func delete(id: String, userId: String) async throws(X.Failure) -> X.UnmuteBroadcastChatUserResponse
        }
    }
}

extension X.API.Broadcasts.Chat.Mutes: HTTP.Interface {}

extension X.API.Broadcasts.Chat.Mutes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/chat/mutes"
        HTTP.Query.form(X.API.Broadcasts.Chat.Mutes.Request.GetQuery.self)
    }
}

extension X.API.Broadcasts.Chat.Mutes.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/chat/mutes"
        HTTP.Body.json(X.API.Broadcasts.Chat.Mutes.Request.CreateRequest.self)
    }
}

extension X.API.Broadcasts.Chat.Mutes.DeleteUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts/chat/mutes"
        \.userId
        HTTP.Query.form(X.API.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery.self)
    }
}

extension X.API.Broadcasts.Chat.Mutes.CreateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "chat/mutes"
        HTTP.Body.json(X.API.Broadcasts.Chat.Mutes.Request.CreateId.self)
    }
}

extension X.API.Broadcasts.Chat.Mutes.DeleteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
        "chat/mutes"
        \.userId
    }
}

extension X.API.Broadcasts.Chat.Mutes {
    public enum Request {}
}

extension X.API.Broadcasts.Chat.Mutes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("broadcast_chat_mute.fields")
        public var broadcastChatMuteFields: X.Joined<String>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            broadcastChatMuteFields: X.Joined<String>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.broadcastChatMuteFields = broadcastChatMuteFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }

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

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteUserIdQuery: Hashable, Sendable, Form.Coded {
        public var broadcastId: String?
        public var hostId: String?

        public init(broadcastId: String? = nil, hostId: String? = nil) {
            self.broadcastId = broadcastId
            self.hostId = hostId
        }
    }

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

extension X.API.Broadcasts.Chat.Mutes.Request.GetQuery {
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
