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
    public struct Bots: Bots.Interface, Sendable {
        public protocol Interface {
            var token: XContracts1.Bots.Token { get }
            func get(_ query: XContracts1.Bots.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.GetHeaders, X.GetBotsResponse>
            func create(_ request: XContracts1.Bots.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.CreateHeaders, X.CreateBotResponse>
            func replace(id: String, _ request: XContracts1.Bots.Request.Replace) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.ReplaceHeaders, X.UpdateBotResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.DeleteHeaders, X.DeleteBotResponse>
        }
    }
}

extension XContracts1.Bots: HTTP.Interface {}

extension XContracts1.Bots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/bots"
        HTTP.Query.form(XContracts1.Bots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Bots.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetBotsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Bots.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetBotsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Bots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/bots"
        HTTP.Body.json(XContracts1.Bots.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Bots.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateBotResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Bots.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateBotResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Bots.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/bots"
        \.id
        HTTP.Body.json(XContracts1.Bots.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Bots.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateBotResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Bots.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateBotResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Bots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/bots"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Bots.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteBotResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Bots.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteBotResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Bots {
    public enum Request {}
}

extension XContracts1.Bots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Bots.Request.GetQuery.UserFields>?
        public var expansions: X.Joined<XContracts1.Bots.Request.GetQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts1.Bots.Request.GetQuery.PostFields>?

        public init(
            userFields: X.Joined<XContracts1.Bots.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<XContracts1.Bots.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<XContracts1.Bots.Request.GetQuery.PostFields>? = nil
        ) {
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension XContracts1.Bots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var displayName: String?
        public var orgOnly: Bool?
        public var scopes: [String]?

        public init(handle: String, displayName: String? = nil, orgOnly: Bool? = nil, scopes: [String]? = nil) {
            self.handle = handle
            self.displayName = displayName
            self.orgOnly = orgOnly
            self.scopes = scopes
        }
    }
}

extension XContracts1.Bots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var dmPermission: XContracts1.Bots.Request.Replace.DmPermission?
        public var handle: String?

        public init(displayName: String? = nil, dmPermission: XContracts1.Bots.Request.Replace.DmPermission? = nil, handle: String? = nil) {
            self.displayName = displayName
            self.dmPermission = dmPermission
            self.handle = handle
        }
    }
}

extension XContracts1.Bots {
    public enum Reply {}
}

extension XContracts1.Bots.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Bots.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Bots.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Bots.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Bots.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Bots.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Bots.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts1.Bots.Request.GetQuery {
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

extension XContracts1.Bots.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension XContracts1.Bots.Request.GetQuery {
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

extension XContracts1.Bots.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Bots.Reply.GetHeaders {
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

extension XContracts1.Bots.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Bots.Reply.CreateHeaders {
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

extension XContracts1.Bots.Request.Replace.DmPermission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "everyone": .everyone
            case "premium": .premium
            case "no_one": .noOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyone: "everyone"
        case .premium: "premium"
        case .noOne: "no_one"
        case .other(let value): value
        }
    }
}

extension XContracts1.Bots.Request.Replace {
    public enum DmPermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyone
        case premium
        case noOne
        case other(String)
    }
}

extension XContracts1.Bots.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Bots.Reply.ReplaceHeaders {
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

extension XContracts1.Bots.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Bots.Reply.DeleteHeaders {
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
