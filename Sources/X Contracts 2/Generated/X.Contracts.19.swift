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

extension XContracts2.Likes.Sample10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts2.Likes.Sample10.Stream.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Likes.Sample10.Stream.Reply.GetHeaders, X.StreamLikesSample10Response>
        }
    }
}

extension XContracts2.Likes.Sample10.Stream: HTTP.Interface {}

extension XContracts2.Likes.Sample10.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/likes/sample10/stream"
        HTTP.Query.form(XContracts2.Likes.Sample10.Stream.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Likes.Sample10.Stream.Reply.GetHeaders>, HTTP.Reply.JSON<X.StreamLikesSample10Response.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Likes.Sample10.Stream.Reply.GetHeaders.self), HTTP.Reply.JSON(X.StreamLikesSample10Response.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Likes.Sample10.Stream {
    public enum Request {}
}

extension XContracts2.Likes.Sample10.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partition: Int32
        public var backfillMinutes: Int32?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("like_with_tweet_author.fields")
        public var likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>?
        public var expansions: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.Expansions>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.MediaFields>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.UserFields>?
        @Named("tweet.fields")
        public var tweetFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.TweetFields>?

        public init(
            partition: Int32,
            backfillMinutes: Int32? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
            expansions: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
            mediaFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
            userFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
            tweetFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.TweetFields>? = nil
        ) {
            self.partition = partition
            self.backfillMinutes = backfillMinutes
            self.startTime = startTime
            self.endTime = endTime
            self.likeWithTweetAuthorFields = likeWithTweetAuthorFields
            self.expansions = expansions
            self.mediaFields = mediaFields
            self.userFields = userFields
            self.tweetFields = tweetFields
        }
    }
}

extension XContracts2.Likes.Sample10.Stream {
    public enum Reply {}
}

extension XContracts2.Likes.Sample10.Stream.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields {
    public var description: String { rawValue }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery.TweetFields {
    public var description: String { rawValue }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery {
    public enum LikeWithTweetAuthorFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachmentsMediaKeys = "attachments_media_keys"
        case createdAt = "created_at"
        case id
        case likedTweetAuthorId = "liked_tweet_author_id"
        case likedTweetId = "liked_tweet_id"
        case timestampMs = "timestamp_ms"
    }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachmentsMediaKeys = "attachments.media_keys"
        case likedTweetAuthorId = "liked_tweet_author_id"
        case likedTweetId = "liked_tweet_id"
    }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery {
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
        case type
        case url
        case variants
        case width
    }
}

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affiliation
        case confirmedEmail = "confirmed_email"
        case connectionStatus = "connection_status"
        case createdAt = "created_at"
        case description
        case entities
        case id
        case isIdentityVerified = "is_identity_verified"
        case location
        case mostRecentTweetId = "most_recent_tweet_id"
        case name
        case parody
        case pinnedTweetId = "pinned_tweet_id"
        case profileBannerUrl = "profile_banner_url"
        case profileImageUrl = "profile_image_url"
        case protected
        case publicMetrics = "public_metrics"
        case receivesYourDm = "receives_your_dm"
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

extension XContracts2.Likes.Sample10.Stream.Request.GetQuery {
    public enum TweetFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case article
        case attachments
        case authorId = "author_id"
        case cardUri = "card_uri"
        case communityId = "community_id"
        case contextAnnotations = "context_annotations"
        case conversationId = "conversation_id"
        case createdAt = "created_at"
        case displayTextRange = "display_text_range"
        case editControls = "edit_controls"
        case editHistoryTweetIds = "edit_history_tweet_ids"
        case entities
        case geo
        case id
        case inReplyToUserId = "in_reply_to_user_id"
        case lang
        case matchedMediaNotes = "matched_media_notes"
        case mediaMetadata = "media_metadata"
        case nonPublicMetrics = "non_public_metrics"
        case noteRequestSuggestions = "note_request_suggestions"
        case noteTweet = "note_tweet"
        case organicMetrics = "organic_metrics"
        case paidPartnership = "paid_partnership"
        case possiblySensitive = "possibly_sensitive"
        case promotedMetrics = "promoted_metrics"
        case publicMetrics = "public_metrics"
        case referencedTweets = "referenced_tweets"
        case replySettings = "reply_settings"
        case scopes
        case source
        case suggestedSourceLinks = "suggested_source_links"
        case suggestedSourceLinksWithCounts = "suggested_source_links_with_counts"
        case text
        case withheld
    }
}

extension XContracts2.Likes.Sample10.Stream.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Likes.Sample10.Stream.Reply.GetHeaders {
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
