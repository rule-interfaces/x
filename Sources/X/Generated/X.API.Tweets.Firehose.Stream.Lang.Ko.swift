import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Tweets.Firehose.Stream.Lang {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ko: Ko.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery) async throws(X.Failure) -> X.StreamPostsFirehoseKoResponse
        }
    }
}

extension X.API.Tweets.Firehose.Stream.Lang.Ko: HTTP.Interface {}

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/firehose/stream/lang/ko"
        HTTP.Query.form(X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Firehose.Stream.Lang.Ko {
    public enum Request {}
}

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partition: Int64
        public var backfillMinutes: Int64?
        @Named("tweet.fields")
        public var tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>?
        public var expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>?
        public var startTime: String?
        public var endTime: String?

        public init(
            partition: Int64,
            backfillMinutes: Int64? = nil,
            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>? = nil,
            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>? = nil,
            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>? = nil,
            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>? = nil,
            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>? = nil,
            startTime: String? = nil,
            endTime: String? = nil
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

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
    public enum TweetFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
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
        case type
        case url
        case variants
        case width
    }
}

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery {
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
