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

extension XContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tweets: Tweets.Interface, Sendable {
        public protocol Interface {
            var analytics: XContracts3.Tweets.Analytics { get }
            var compliance: XContracts3.Tweets.Compliance { get }
            var counts: XContracts3.Tweets.Counts { get }
            var firehose: XContracts3.Tweets.Firehose { get }
            var label: XContracts3.Tweets.Label { get }
            var sample: XContracts3.Tweets.Sample { get }
            var sample10: XContracts3.Tweets.Sample10 { get }
            var search: XContracts3.Tweets.Search { get }
            var likingUsers: XContracts3.Tweets.LikingUsers { get }
            var quoteTweets: XContracts3.Tweets.QuoteTweets { get }
            var retweetedBy: XContracts3.Tweets.RetweetedBy { get }
            var retweets: XContracts3.Tweets.Retweets { get }
            var hidden: XContracts3.Tweets.Hidden { get }
            func get(_ query: XContracts3.Tweets.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.GetQueryHeaders, X.GetPostsByIdsResponse>
            func create(
                _ headers: XContracts3.Tweets.Request.CreateHeaders,
                _ request: XContracts3.Tweets.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.CreateHeaders, X.CreatePostsResponse>
            func get(id: String, _ query: XContracts3.Tweets.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.GetIdHeaders, X.GetPostsByIdResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.DeleteHeaders, X.DeletePostsResponse>
        }
    }
}

extension XContracts3.Tweets: HTTP.Interface {}

extension XContracts3.Tweets.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets"
        HTTP.Query.form(XContracts3.Tweets.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetPostsByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetPostsByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets"
        HTTP.Header.record(XContracts3.Tweets.Request.CreateHeaders.self)
        HTTP.Body.json(XContracts3.Tweets.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreatePostsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreatePostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets"
        \.id
        HTTP.Query.form(XContracts3.Tweets.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetPostsByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetPostsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/tweets"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeletePostsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeletePostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets {
    public enum Request {}
}

extension XContracts3.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PostFields>?
        public var expansions: X.Joined<XContracts3.Tweets.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Tweets.Request.GetQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts3.Tweets.Request.GetQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PlaceFields>?

        public init(
            ids: X.Joined<String>,
            postFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PostFields>? = nil,
            expansions: X.Joined<XContracts3.Tweets.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts3.Tweets.Request.GetQuery.UserFields>? = nil,
            mediaFields: X.Joined<XContracts3.Tweets.Request.GetQuery.MediaFields>? = nil,
            pollFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PollFields>? = nil,
            placeFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PlaceFields>? = nil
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

extension XContracts3.Tweets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XContracts3.Tweets.Request {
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
        public var replySettings: XContracts3.Tweets.Request.Create.ReplySettings?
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
            replySettings: XContracts3.Tweets.Request.Create.ReplySettings? = nil,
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

extension XContracts3.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("post.fields")
        public var postFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PostFields>?
        public var expansions: X.Joined<XContracts3.Tweets.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.UserFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.MediaFields>?
        @Named("poll.fields")
        public var pollFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PollFields>?
        @Named("place.fields")
        public var placeFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PlaceFields>?

        public init(
            postFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PostFields>? = nil,
            expansions: X.Joined<XContracts3.Tweets.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.UserFields>? = nil,
            mediaFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.MediaFields>? = nil,
            pollFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PollFields>? = nil,
            placeFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PlaceFields>? = nil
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

extension XContracts3.Tweets {
    public enum Reply {}
}

extension XContracts3.Tweets.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Reply {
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

extension XContracts3.Tweets.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery.PollFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery.PlaceFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetQuery {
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

extension XContracts3.Tweets.Request.GetQuery {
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

extension XContracts3.Tweets.Request.GetQuery {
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

extension XContracts3.Tweets.Request.GetQuery {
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

extension XContracts3.Tweets.Request.GetQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension XContracts3.Tweets.Request.GetQuery {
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

extension XContracts3.Tweets.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Reply.GetQueryHeaders {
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

extension XContracts3.Tweets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XContracts3.Tweets.Request.Create.ReplySettings {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .following: "following"
        case .mentionedUsers: "mentionedUsers"
        case .subscribers: "subscribers"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension XContracts3.Tweets.Request.Create {
    public enum ReplySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case following
        case mentionedUsers
        case subscribers
        case verified
        case other(String)
    }
}

extension XContracts3.Tweets.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "idempotency-replayed", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, idempotencyReplayed: values.idempotencyReplayed, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, idempotencyReplayed: idempotencyReplayed, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Reply.CreateHeaders {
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

extension XContracts3.Tweets.Request.GetIdQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery.PollFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery.PlaceFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Request.GetIdQuery {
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

extension XContracts3.Tweets.Request.GetIdQuery {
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

extension XContracts3.Tweets.Request.GetIdQuery {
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

extension XContracts3.Tweets.Request.GetIdQuery {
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

extension XContracts3.Tweets.Request.GetIdQuery {
    public enum PollFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case durationMinutes = "duration_minutes"
        case endDatetime = "end_datetime"
        case id
        case options
        case votingStatus = "voting_status"
    }
}

extension XContracts3.Tweets.Request.GetIdQuery {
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

extension XContracts3.Tweets.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Reply.GetIdHeaders {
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

extension XContracts3.Tweets.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Reply.DeleteHeaders {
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
