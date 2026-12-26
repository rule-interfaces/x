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
    public struct Moderators: Moderators.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders, X.GetChatModeratorsResponse>
            func create(
                _ request: XContracts1.Broadcasts.Chat.Moderators.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders, X.AddChatModeratorResponse>
            func delete(userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders, X.RemoveChatModeratorResponse>
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators: HTTP.Interface {}

extension XContracts1.Broadcasts.Chat.Moderators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/chat/moderators"
        HTTP.Query.form(XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatModeratorsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatModeratorsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/chat/moderators"
        HTTP.Body.json(XContracts1.Broadcasts.Chat.Moderators.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders>, HTTP.Reply.JSON<X.AddChatModeratorResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.AddChatModeratorResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts/chat/moderators"
        \.userId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.RemoveChatModeratorResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.RemoveChatModeratorResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Chat.Moderators {
    public enum Request {}
}

extension XContracts1.Broadcasts.Chat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields>?
        public var expansions: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields>?

        public init(
            userFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields>? = nil
        ) {
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery {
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

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery {
    public enum PostFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case article
        case articleTitle = "article_title"
        case attachments
        case cardUri = "card_uri"
        case communityId = "community_id"
        case contextAnnotations = "context_annotations"
        case conversationId = "conversation_id"
        case createdAt = "created_at"
        case displayTextRange = "display_text_range"
        case editControls = "edit_controls"
        case entities
        case geo
        case id
        case lang
        case matchedMediaNotes = "matched_media_notes"
        case mediaMetadata = "media_metadata"
        case nonPublicMetrics = "non_public_metrics"
        case notePost = "note_post"
        case noteRequestSuggestions = "note_request_suggestions"
        case organicMetrics = "organic_metrics"
        case paidPartnership = "paid_partnership"
        case possiblySensitive = "possibly_sensitive"
        case promotedMetrics = "promoted_metrics"
        case publicMetrics = "public_metrics"
        case replySettings = "reply_settings"
        case scopes
        case source
        case suggestedSourceLinks = "suggested_source_links"
        case suggestedSourceLinksWithCounts = "suggested_source_links_with_counts"
        case text
        case withheld
    }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders {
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

extension XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders {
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

extension XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders {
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
