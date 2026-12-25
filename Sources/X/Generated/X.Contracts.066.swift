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
    public struct DmEvents: DmEvents.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.DmEvents.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.GetQueryHeaders, X.GetDirectMessagesEventsResponse>
            func get(
                eventId: String,
                _ query: X.API.DmEvents.Request.GetEventIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.GetEventIdHeaders, X.GetDirectMessagesEventsByIdResponse>
            func delete(eventId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.DeleteHeaders, X.DeleteDirectMessagesEventsResponse>
        }
    }
}

extension X.API.DmEvents: HTTP.Interface {}

extension X.API.DmEvents.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/dm_events"
        HTTP.Query.form(X.API.DmEvents.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmEvents.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetDirectMessagesEventsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmEvents.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetDirectMessagesEventsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmEvents.GetEventId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/dm_events"
        \.eventId
        HTTP.Query.form(X.API.DmEvents.Request.GetEventIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmEvents.Reply.GetEventIdHeaders>, HTTP.Reply.JSON<X.GetDirectMessagesEventsByIdResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmEvents.Reply.GetEventIdHeaders.self), HTTP.Reply.JSON(X.GetDirectMessagesEventsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmEvents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/dm_events"
        \.eventId
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmEvents.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteDirectMessagesEventsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmEvents.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteDirectMessagesEventsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmEvents {
    public enum Request {}
}

extension X.API.DmEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        public var eventTypes: X.Joined<X.API.DmEvents.Request.GetQueryQuery.EventTypes>?
        @Named("dm_event.fields")
        public var dmEventFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.DmEventFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.UserFields>?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.PostFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.MediaFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            eventTypes: X.Joined<X.API.DmEvents.Request.GetQueryQuery.EventTypes>? = nil,
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.MediaFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.eventTypes = eventTypes
            self.dmEventFields = dmEventFields
            self.expansions = expansions
            self.userFields = userFields
            self.postFields = postFields
            self.mediaFields = mediaFields
        }
    }
}

extension X.API.DmEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEventIdQuery: Hashable, Sendable, Form.Coded {
        @Named("dm_event.fields")
        public var dmEventFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.DmEventFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.UserFields>?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.PostFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.MediaFields>?

        public init(
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.MediaFields>? = nil
        ) {
            self.dmEventFields = dmEventFields
            self.expansions = expansions
            self.userFields = userFields
            self.postFields = postFields
            self.mediaFields = mediaFields
        }
    }
}

extension X.API.DmEvents {
    public enum Reply {}
}

extension X.API.DmEvents.Reply {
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

extension X.API.DmEvents.Reply {
    public struct GetEventIdHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.DmEvents.Reply {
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

extension X.API.DmEvents.Request.GetQueryQuery {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded {
        case messageCreate = "MessageCreate"
        case participantsJoin = "ParticipantsJoin"
        case participantsLeave = "ParticipantsLeave"
    }
}

extension X.API.DmEvents.Request.GetQueryQuery {
    public enum DmEventFields: String, Hashable, Sendable, Form.Coded {
        case attachments
        case createdAt = "created_at"
        case dmConversationId = "dm_conversation_id"
        case entities
        case eventType = "event_type"
        case id
        case text
    }
}

extension X.API.DmEvents.Request.GetQueryQuery {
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

extension X.API.DmEvents.Request.GetQueryQuery {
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

extension X.API.DmEvents.Request.GetQueryQuery {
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

extension X.API.DmEvents.Request.GetEventIdQuery {
    public enum DmEventFields: String, Hashable, Sendable, Form.Coded {
        case attachments
        case createdAt = "created_at"
        case dmConversationId = "dm_conversation_id"
        case entities
        case eventType = "event_type"
        case id
        case text
    }
}

extension X.API.DmEvents.Request.GetEventIdQuery {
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

extension X.API.DmEvents.Request.GetEventIdQuery {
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

extension X.API.DmEvents.Request.GetEventIdQuery {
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
