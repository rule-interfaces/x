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
    public struct Blocking: Blocking.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Users.Blocking.Request.GetQuery) async throws(X.Failure) -> X.GetUsersBlockingResponse
            func create(id: String, _ request: X.API.Users.Blocking.Request.Create) async throws(X.Failure) -> X.UsersIdBlockResponse
            func delete(sourceUserId: String, targetUserId: String) async throws(X.Failure) -> X.UsersIdUnblockResponse
        }
    }
}

extension X.API.Users.Blocking: HTTP.Interface {}

extension X.API.Users.Blocking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "blocking"
        HTTP.Query.form(X.API.Users.Blocking.Request.GetQuery.self)
    }
}

extension X.API.Users.Blocking.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "blocking"
        HTTP.Body.json(X.API.Users.Blocking.Request.Create.self)
    }
}

extension X.API.Users.Blocking.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.sourceUserId
        "blocking"
        \.targetUserId
    }
}

extension X.API.Users.Blocking {
    public enum Request {}
}

extension X.API.Users.Blocking.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.UserFields>?
        public var expansions: X.Joined<X.API.Users.Blocking.Request.GetQuery.Expansions>?
        @Named("post.fields")
        public var postFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.PostFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            userFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Users.Blocking.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.PostFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.userFields = userFields
            self.expansions = expansions
            self.postFields = postFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targetUserId: String

        public init(targetUserId: String) {
            self.targetUserId = targetUserId
        }
    }
}

extension X.API.Users.Blocking.Request.GetQuery {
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

extension X.API.Users.Blocking.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case affiliation
        case mostRecentPostId = "most_recent_post_id"
        case pinnedPostId = "pinned_post_id"
    }
}

extension X.API.Users.Blocking.Request.GetQuery {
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
