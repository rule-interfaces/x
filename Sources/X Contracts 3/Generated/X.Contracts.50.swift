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

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookmarks: Bookmarks.Interface, Sendable {
        public protocol Interface {
            var folders: XContracts3.Users.Bookmarks.Folders { get }
            func get(
                id: String,
                _ query: XContracts3.Users.Bookmarks.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.GetHeaders, X.GetUsersBookmarksResponse>
            func create(
                id: String,
                _ headers: XContracts3.Users.Bookmarks.Request.CreateHeaders,
                _ request: XContracts3.Users.Bookmarks.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.CreateHeaders, X.CreateUsersBookmarkResponse>
            func delete(id: String, tweetId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.DeleteHeaders, X.DeleteUsersBookmarkResponse>
        }
    }
}

extension XContracts3.Users.Bookmarks: HTTP.Interface {}

extension XContracts3.Users.Bookmarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks"
        HTTP.Query.form(XContracts3.Users.Bookmarks.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsersBookmarksResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsersBookmarksResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Bookmarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "bookmarks"
        HTTP.Header.record(XContracts3.Users.Bookmarks.Request.CreateHeaders.self)
        HTTP.Body.json(XContracts3.Users.Bookmarks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateUsersBookmarkResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateUsersBookmarkResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Bookmarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "bookmarks"
        \.tweetId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteUsersBookmarkResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteUsersBookmarkResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Bookmarks {
    public enum Request {}
}

extension XContracts3.Users.Bookmarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PostFields>?
        public var expansions: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PlaceFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            postFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
            expansions: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
            mediaFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
            placeFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.postFields = postFields
            self.expansions = expansions
            self.userFields = userFields
            self.mediaFields = mediaFields
            self.pollFields = pollFields
            self.placeFields = placeFields
        }
    }
}

extension XContracts3.Users.Bookmarks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XContracts3.Users.Bookmarks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var folderId: String?
        public var tweetId: String?
        public var tweetIds: [String]?

        public init(folderId: String? = nil, tweetId: String? = nil, tweetIds: [String]? = nil) {
            self.folderId = folderId
            self.tweetId = tweetId
            self.tweetIds = tweetIds
        }
    }
}

extension XContracts3.Users.Bookmarks {
    public enum Reply {}
}

extension XContracts3.Users.Bookmarks.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var idempotencyReplayed: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, idempotencyReplayed: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.idempotencyReplayed = idempotencyReplayed
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.PollFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery.PlaceFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery {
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

extension XContracts3.Users.Bookmarks.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case articleCoverMedia = "article.cover_media"
        case articleMediaEntities = "article.media_entities"
        case attachmentsMediaKeys = "attachments.media_keys"
        case attachmentsMediaSourceTweet = "attachments.media_source_tweet"
        case attachmentsPollIds = "attachments.poll_ids"
        case authorId = "author_id"
        case editHistoryPostIds = "edit_history_post_ids"
        case entitiesMentionsUsername = "entities.mentions.username"
        case geoPlaceId = "geo.place_id"
        case inReplyToUserId = "in_reply_to_user_id"
        case referencedPosts = "referenced_posts"
        case username
    }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery {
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

extension XContracts3.Users.Bookmarks.Request.GetQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case altText = "alt_text"
        case durationMs = "duration_ms"
        case height
        case mediaKey = "media_key"
        case nonPublicMetrics = "non_public_metrics"
        case organicMetrics = "organic_metrics"
        case previewImageUrl = "preview_image_url"
        case promotedMetrics = "promoted_metrics"
        case publicMetrics = "public_metrics"
        case revenue
        case type
        case url
        case variants
        case width
    }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension XContracts3.Users.Bookmarks.Request.GetQuery {
    public enum PlaceFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case containedWithin = "contained_within"
        case country
        case countryCode = "country_code"
        case fullName = "full_name"
        case geo
        case id
        case name
        case placeType = "place_type"
    }
}

extension XContracts3.Users.Bookmarks.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Reply.GetHeaders {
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

extension XContracts3.Users.Bookmarks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XContracts3.Users.Bookmarks.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "idempotency-replayed", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, idempotencyReplayed: values.idempotencyReplayed, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, idempotencyReplayed: idempotencyReplayed, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("idempotency-replayed")
        public var idempotencyReplayed: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, idempotencyReplayed: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.idempotencyReplayed = idempotencyReplayed
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Reply.DeleteHeaders {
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
