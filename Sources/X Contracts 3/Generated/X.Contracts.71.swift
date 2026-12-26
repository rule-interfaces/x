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
import JSON
public import X_Types
public import X_Types_1

extension XContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var by: XContracts3.Users.By { get }
            var compliance: XContracts3.Users.Compliance { get }
            var me: XContracts3.Users.Me { get }
            var personalizedTrends: XContracts3.Users.PersonalizedTrends { get }
            var publicKeys: XContracts3.Users.PublicKeys { get }
            var repostsOfMe: XContracts3.Users.RepostsOfMe { get }
            var search: XContracts3.Users.Search { get }
            var affiliates: XContracts3.Users.Affiliates { get }
            var blocking: XContracts3.Users.Blocking { get }
            var bookmarks: XContracts3.Users.Bookmarks { get }
            var broadcasts: XContracts3.Users.Broadcasts { get }
            var dm: XContracts3.Users.Dm { get }
            var followedLists: XContracts3.Users.FollowedLists { get }
            var followers: XContracts3.Users.Followers { get }
            var following: XContracts3.Users.Following { get }
            var likedTweets: XContracts3.Users.LikedTweets { get }
            var likes: XContracts3.Users.Likes { get }
            var listMemberships: XContracts3.Users.ListMemberships { get }
            var mentions: XContracts3.Users.Mentions { get }
            var muting: XContracts3.Users.Muting { get }
            var ownedLists: XContracts3.Users.OwnedLists { get }
            var pinnedLists: XContracts3.Users.PinnedLists { get }
            var retweets: XContracts3.Users.Retweets { get }
            var sources: XContracts3.Users.Sources { get }
            var timelines: XContracts3.Users.Timelines { get }
            var tweets: XContracts3.Users.Tweets { get }
            func get(_ query: XContracts3.Users.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Reply.GetQueryHeaders, X.GetUsersByIdsResponse>
            func get(id: String, _ query: XContracts3.Users.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Reply.GetIdHeaders, X.GetUsersByIdResponse>
        }
    }
}

extension XContracts3.Users: HTTP.Interface {}

extension XContracts3.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        HTTP.Query.form(XContracts3.Users.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetUsersByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetUsersByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        HTTP.Query.form(XContracts3.Users.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetUsersByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetUsersByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users {
    public enum Request {}
}

extension XContracts3.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Users.Request.GetQuery.UserFields>?
        public var expansions: X.Joined<XContracts3.Users.Request.GetQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Users.Request.GetQuery.PostFields>?

        public init(
            ids: X.Joined<String>,
            userFields: X.Joined<XContracts3.Users.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<XContracts3.Users.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<XContracts3.Users.Request.GetQuery.PostFields>? = nil
        ) {
            self.ids = ids
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension XContracts3.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Users.Request.GetIdQuery.UserFields>?
        public var expansions: X.Joined<XContracts3.Users.Request.GetIdQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Users.Request.GetIdQuery.PostFields>?

        public init(
            userFields: X.Joined<XContracts3.Users.Request.GetIdQuery.UserFields>? = nil,
            expansions: X.Joined<XContracts3.Users.Request.GetIdQuery.Expansions>? = nil,
            postFields: X.Joined<XContracts3.Users.Request.GetIdQuery.PostFields>? = nil
        ) {
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension XContracts3.Users {
    public enum Reply {}
}

extension XContracts3.Users.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetQuery {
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

extension XContracts3.Users.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension XContracts3.Users.Request.GetQuery {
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

extension XContracts3.Users.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Reply.GetQueryHeaders {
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

extension XContracts3.Users.Request.GetIdQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetIdQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetIdQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Request.GetIdQuery {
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

extension XContracts3.Users.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension XContracts3.Users.Request.GetIdQuery {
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

extension XContracts3.Users.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Reply.GetIdHeaders {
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
