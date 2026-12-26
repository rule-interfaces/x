public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import X_Types
public import X_Types_1

extension XContracts3.Users.Timelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReverseChronological: ReverseChronological.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders, X.GetUsersTimelineResponse>
        }
    }
}

extension XContracts3.Users.Timelines.ReverseChronological: HTTP.Interface {}

extension XContracts3.Users.Timelines.ReverseChronological.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "timelines/reverse_chronological"
        HTTP.Query.form(XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsersTimelineResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsersTimelineResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Timelines.ReverseChronological {
    public enum Request {}
}

extension XContracts3.Users.Timelines.ReverseChronological.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceId: String?
        public var untilId: String?
        public var exclude: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>?
        public var expansions: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceId: String? = nil,
            untilId: String? = nil,
            exclude: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>? = nil,
            postFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>? = nil,
            expansions: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>? = nil,
            mediaFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>? = nil,
            placeFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.startTime = startTime
            self.endTime = endTime
            self.sinceId = sinceId
            self.untilId = untilId
            self.exclude = exclude
            self.postFields = postFields
            self.expansions = expansions
            self.userFields = userFields
            self.mediaFields = mediaFields
            self.pollFields = pollFields
            self.placeFields = placeFields
        }
    }
}

extension XContracts3.Users.Timelines.ReverseChronological {
    public enum Reply {}
}

extension XContracts3.Users.Timelines.ReverseChronological.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
    public enum Exclude: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case replies
        case retweets
    }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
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

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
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

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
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

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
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

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery {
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

extension XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders {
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
