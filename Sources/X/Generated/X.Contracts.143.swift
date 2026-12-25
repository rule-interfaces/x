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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tweets: Tweets.Interface, Sendable {
        public protocol Interface {
            var analytics: X.API.Tweets.Analytics { get }
            var compliance: X.API.Tweets.Compliance { get }
            var counts: X.API.Tweets.Counts { get }
            var firehose: X.API.Tweets.Firehose { get }
            var label: X.API.Tweets.Label { get }
            var sample: X.API.Tweets.Sample { get }
            var sample10: X.API.Tweets.Sample10 { get }
            var search: X.API.Tweets.Search { get }
            var likingUsers: X.API.Tweets.LikingUsers { get }
            var quoteTweets: X.API.Tweets.QuoteTweets { get }
            var retweetedBy: X.API.Tweets.RetweetedBy { get }
            var retweets: X.API.Tweets.Retweets { get }
            var hidden: X.API.Tweets.Hidden { get }
            func get(_ query: X.API.Tweets.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.GetQueryHeaders, X.GetPostsByIdsResponse>
            func create(_ request: X.API.Tweets.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.CreateHeaders, X.CreatePostsResponse>
            func get(id: String, _ query: X.API.Tweets.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.GetIdHeaders, X.GetPostsByIdResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.DeleteHeaders, X.DeletePostsResponse>
        }
    }
}

extension X.API.Tweets: HTTP.Interface {}

extension X.API.Tweets.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets"
        HTTP.Query.form(X.API.Tweets.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetPostsByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetPostsByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets"
        HTTP.Body.json(X.API.Tweets.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreatePostsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreatePostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets"
        \.id
        HTTP.Query.form(X.API.Tweets.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetPostsByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetPostsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/tweets"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeletePostsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeletePostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets {
    public enum Request {}
}

extension X.API.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PostFields>?
        public var expansions: X.Joined<X.API.Tweets.Request.GetQueryQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PlaceFields>?

        public init(
            ids: X.Joined<String>,
            postFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PostFields>? = nil,
            expansions: X.Joined<X.API.Tweets.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.UserFields>? = nil,
            mediaFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PollFields>? = nil,
            placeFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PlaceFields>? = nil
        ) {
            self.ids = ids
            self.postFields = postFields
            self.expansions = expansions
            self.userFields = userFields
            self.mediaFields = mediaFields
            self.pollFields = pollFields
            self.placeFields = placeFields
        }
    }
}

extension X.API.Tweets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cardUri: String?
        public var clip: X.CreatePostsClip?
        public var communityId: String?
        public var directMessageDeepLink: String?
        public var editOptions: X.CreatePostsEditOptions?
        public var forSuperFollowersOnly: Bool?
        public var geo: X.CreatePostsGeo?
        public var madeWithAi: Bool?
        public var media: X.CreatePostsMedia?
        public var nullcast: Bool?
        public var paidPartnership: Bool?
        public var poll: X.CreatePostsPoll?
        public var quoteTweetId: String?
        public var reply: X.CreatePostsReply?
        public var replySettings: X.API.Tweets.Request.Create.ReplySettings?
        public var shareWithFollowers: Bool?
        public var text: String?

        public init(
            cardUri: String? = nil,
            clip: X.CreatePostsClip? = nil,
            communityId: String? = nil,
            directMessageDeepLink: String? = nil,
            editOptions: X.CreatePostsEditOptions? = nil,
            forSuperFollowersOnly: Bool? = nil,
            geo: X.CreatePostsGeo? = nil,
            madeWithAi: Bool? = nil,
            media: X.CreatePostsMedia? = nil,
            nullcast: Bool? = nil,
            paidPartnership: Bool? = nil,
            poll: X.CreatePostsPoll? = nil,
            quoteTweetId: String? = nil,
            reply: X.CreatePostsReply? = nil,
            replySettings: X.API.Tweets.Request.Create.ReplySettings? = nil,
            shareWithFollowers: Bool? = nil,
            text: String? = nil
        ) {
            self.cardUri = cardUri
            self.clip = clip
            self.communityId = communityId
            self.directMessageDeepLink = directMessageDeepLink
            self.editOptions = editOptions
            self.forSuperFollowersOnly = forSuperFollowersOnly
            self.geo = geo
            self.madeWithAi = madeWithAi
            self.media = media
            self.nullcast = nullcast
            self.paidPartnership = paidPartnership
            self.poll = poll
            self.quoteTweetId = quoteTweetId
            self.reply = reply
            self.replySettings = replySettings
            self.shareWithFollowers = shareWithFollowers
            self.text = text
        }
    }
}

extension X.API.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PostFields>?
        public var expansions: X.Joined<X.API.Tweets.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Tweets.Request.GetIdQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Tweets.Request.GetIdQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PlaceFields>?

        public init(
            postFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PostFields>? = nil,
            expansions: X.Joined<X.API.Tweets.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Tweets.Request.GetIdQuery.UserFields>? = nil,
            mediaFields: X.Joined<X.API.Tweets.Request.GetIdQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PollFields>? = nil,
            placeFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PlaceFields>? = nil
        ) {
            self.postFields = postFields
            self.expansions = expansions
            self.userFields = userFields
            self.mediaFields = mediaFields
            self.pollFields = pollFields
            self.placeFields = placeFields
        }
    }
}

extension X.API.Tweets {
    public enum Reply {}
}

extension X.API.Tweets.Reply {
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

extension X.API.Tweets.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var idempotencyReplayed: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, idempotencyReplayed: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.idempotencyReplayed = idempotencyReplayed
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "idempotency-replayed", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, idempotencyReplayed: values.idempotencyReplayed, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, idempotencyReplayed: idempotencyReplayed, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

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
}

extension X.API.Tweets.Reply {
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

extension X.API.Tweets.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Tweets.Request.GetQueryQuery {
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

extension X.API.Tweets.Request.GetQueryQuery {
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

extension X.API.Tweets.Request.GetQueryQuery {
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

extension X.API.Tweets.Request.GetQueryQuery {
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

extension X.API.Tweets.Request.GetQueryQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension X.API.Tweets.Request.GetQueryQuery {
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

extension X.API.Tweets.Request.Create {
    public enum ReplySettings: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case following
        case mentionedUsers
        case subscribers
        case verified
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "following": .following
                case "mentionedUsers": .mentionedUsers
                case "subscribers": .subscribers
                case "verified": .verified
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .following: "following"
            case .mentionedUsers: "mentionedUsers"
            case .subscribers: "subscribers"
            case .verified: "verified"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Tweets.Request.GetIdQuery {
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

extension X.API.Tweets.Request.GetIdQuery {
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

extension X.API.Tweets.Request.GetIdQuery {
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

extension X.API.Tweets.Request.GetIdQuery {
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

extension X.API.Tweets.Request.GetIdQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension X.API.Tweets.Request.GetIdQuery {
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
