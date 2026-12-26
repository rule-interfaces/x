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

extension XContracts3.Tweets.Firehose.Stream.Lang {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ja: Ja.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders, X.StreamPostsFirehoseJaResponse>
        }
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja: HTTP.Interface {}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/firehose/stream/lang/ja"
        HTTP.Query.form(XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders>, HTTP.Reply.JSON<X.StreamPostsFirehoseJaResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders.self), HTTP.Reply.JSON(X.StreamPostsFirehoseJaResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja {
    public enum Request {}
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partition: Int32
        public var backfillMinutes: Int32?
        @Named("tweet.fields")
        public var tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.TweetFields>?
        public var expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.Expansions>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PollFields>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.UserFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PlaceFields>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            partition: Int32,
            backfillMinutes: Int32? = nil,
            tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.TweetFields>? = nil,
            expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.Expansions>? = nil,
            mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PollFields>? = nil,
            userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.UserFields>? = nil,
            placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PlaceFields>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.partition = partition
            self.backfillMinutes = backfillMinutes
            self.tweetFields = tweetFields
            self.expansions = expansions
            self.mediaFields = mediaFields
            self.pollFields = pollFields
            self.userFields = userFields
            self.placeFields = placeFields
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja {
    public enum Reply {}
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.TweetFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PollFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PlaceFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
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

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case articleCoverMedia = "article.cover_media"
        case articleMediaEntities = "article.media_entities"
        case attachmentsMediaKeys = "attachments.media_keys"
        case attachmentsMediaSourceTweet = "attachments.media_source_tweet"
        case attachmentsPollIds = "attachments.poll_ids"
        case authorId = "author_id"
        case editHistoryTweetIds = "edit_history_tweet_ids"
        case entitiesMentionsUsername = "entities.mentions.username"
        case geoPlaceId = "geo.place_id"
        case inReplyToUserId = "in_reply_to_user_id"
        case entitiesNoteMentionsUsername = "entities.note.mentions.username"
        case referencedTweetsId = "referenced_tweets.id"
        case referencedTweetsIdAttachmentsMediaKeys = "referenced_tweets.id.attachments.media_keys"
        case referencedTweetsIdAuthorId = "referenced_tweets.id.author_id"
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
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

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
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

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery {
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

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders {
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
