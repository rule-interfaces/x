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
public import X_Types
public import X_Types_1

extension XContracts2.DmConversations.With {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DmEvents: DmEvents.Interface, Sendable {
        public protocol Interface {
            func get(
                participantId: String,
                _ query: XContracts2.DmConversations.With.DmEvents.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders, X.GetDirectMessagesEventsByParticipantIdResponse>
        }
    }
}

extension XContracts2.DmConversations.With.DmEvents: HTTP.Interface {}

extension XContracts2.DmConversations.With.DmEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/dm_conversations/with"
        \.participantId
        "dm_events"
        HTTP.Query.form(XContracts2.DmConversations.With.DmEvents.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders>,
                HTTP.Reply.JSON<X.GetDirectMessagesEventsByParticipantIdResponse.Codec>
            >,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetDirectMessagesEventsByParticipantIdResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts2.DmConversations.With.DmEvents {
    public enum Request {}
}

extension XContracts2.DmConversations.With.DmEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        public var eventTypes: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>?
        @Named("dm_event.fields")
        public var dmEventFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.UserFields>?
        @Named("post.fields")
        public var postFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.PostFields>?
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            eventTypes: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>? = nil,
            dmEventFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.UserFields>? = nil,
            postFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.PostFields>? = nil,
            mediaFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>? = nil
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

extension XContracts2.DmConversations.With.DmEvents {
    public enum Reply {}
}

extension XContracts2.DmConversations.With.DmEvents.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery.EventTypes {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery.PostFields {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case messageCreate = "MessageCreate"
        case participantsJoin = "ParticipantsJoin"
        case participantsLeave = "ParticipantsLeave"
    }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery {
    public enum DmEventFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachments
        case createdAt = "created_at"
        case dmConversationId = "dm_conversation_id"
        case entities
        case eventType = "event_type"
        case id
        case text
    }
}

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery {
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

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery {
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

extension XContracts2.DmConversations.With.DmEvents.Request.GetQuery {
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

extension XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders {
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
