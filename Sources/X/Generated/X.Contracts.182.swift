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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var by: X.API.Users.By { get }
            var compliance: X.API.Users.Compliance { get }
            var me: X.API.Users.Me { get }
            var personalizedTrends: X.API.Users.PersonalizedTrends { get }
            var publicKeys: X.API.Users.PublicKeys { get }
            var repostsOfMe: X.API.Users.RepostsOfMe { get }
            var search: X.API.Users.Search { get }
            var affiliates: X.API.Users.Affiliates { get }
            var blocking: X.API.Users.Blocking { get }
            var bookmarks: X.API.Users.Bookmarks { get }
            var broadcasts: X.API.Users.Broadcasts { get }
            var dm: X.API.Users.Dm { get }
            var followedLists: X.API.Users.FollowedLists { get }
            var followers: X.API.Users.Followers { get }
            var following: X.API.Users.Following { get }
            var likedTweets: X.API.Users.LikedTweets { get }
            var likes: X.API.Users.Likes { get }
            var listMemberships: X.API.Users.ListMemberships { get }
            var mentions: X.API.Users.Mentions { get }
            var muting: X.API.Users.Muting { get }
            var ownedLists: X.API.Users.OwnedLists { get }
            var pinnedLists: X.API.Users.PinnedLists { get }
            var retweets: X.API.Users.Retweets { get }
            var sources: X.API.Users.Sources { get }
            var timelines: X.API.Users.Timelines { get }
            var tweets: X.API.Users.Tweets { get }
            func get(_ query: X.API.Users.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Reply.GetQueryHeaders, X.GetUsersByIdsResponse>
            func get(id: String, _ query: X.API.Users.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Reply.GetIdHeaders, X.GetUsersByIdResponse>
        }
    }
}

extension X.API.Users: HTTP.Interface {}

extension X.API.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        HTTP.Query.form(X.API.Users.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetUsersByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetUsersByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        HTTP.Query.form(X.API.Users.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetUsersByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetUsersByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users {
    public enum Request {}
}

extension X.API.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.Request.GetQueryQuery.UserFields>?
        public var expansions: X.Joined<X.API.Users.Request.GetQueryQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Users.Request.GetQueryQuery.PostFields>?

        public init(
            ids: X.Joined<String>,
            userFields: X.Joined<X.API.Users.Request.GetQueryQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Users.Request.GetQueryQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Users.Request.GetQueryQuery.PostFields>? = nil
        ) {
            self.ids = ids
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension X.API.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.Request.GetIdQuery.UserFields>?
        public var expansions: X.Joined<X.API.Users.Request.GetIdQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Users.Request.GetIdQuery.PostFields>?

        public init(
            userFields: X.Joined<X.API.Users.Request.GetIdQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Users.Request.GetIdQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Users.Request.GetIdQuery.PostFields>? = nil
        ) {
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }
}

extension X.API.Users {
    public enum Reply {}
}

extension X.API.Users.Reply {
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

extension X.API.Users.Reply {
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

extension X.API.Users.Request.GetQueryQuery {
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

extension X.API.Users.Request.GetQueryQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension X.API.Users.Request.GetQueryQuery {
    public enum PostFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Users.Request.GetIdQuery {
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

extension X.API.Users.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension X.API.Users.Request.GetIdQuery {
    public enum PostFields: String, Hashable, Sendable, Form.Coded {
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
