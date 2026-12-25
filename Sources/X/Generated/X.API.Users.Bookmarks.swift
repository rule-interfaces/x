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

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookmarks: Bookmarks.Interface, Sendable {
        public protocol Interface {
            var folders: X.API.Users.Bookmarks.Folders { get }
            func get(id: String, _ query: X.API.Users.Bookmarks.Request.GetQuery) async throws(X.Failure) -> X.GetUsersBookmarksResponse
            func create(id: String, _ request: X.API.Users.Bookmarks.Request.Create) async throws(X.Failure) -> X.CreateUsersBookmarkResponse
            func delete(id: String, tweetId: String) async throws(X.Failure) -> X.DeleteUsersBookmarkResponse
        }
    }
}

extension X.API.Users.Bookmarks: HTTP.Interface {}

extension X.API.Users.Bookmarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks"
        HTTP.Query.form(X.API.Users.Bookmarks.Request.GetQuery.self)
    }
}

extension X.API.Users.Bookmarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "bookmarks"
        HTTP.Body.json(X.API.Users.Bookmarks.Request.Create.self)
    }
}

extension X.API.Users.Bookmarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "bookmarks"
        \.tweetId
    }
}

extension X.API.Users.Bookmarks {
    public enum Request {}
}

extension X.API.Users.Bookmarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PostFields>?
        public var expansions: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PlaceFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            postFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
            expansions: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
            mediaFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
            placeFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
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

extension X.API.Users.Bookmarks.Request.GetQuery {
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

extension X.API.Users.Bookmarks.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Users.Bookmarks.Request.GetQuery {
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

extension X.API.Users.Bookmarks.Request.GetQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Users.Bookmarks.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension X.API.Users.Bookmarks.Request.GetQuery {
    public enum PlaceFields: String, Hashable, Sendable, Form.Coded {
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
