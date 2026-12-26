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

extension XContracts2.Spaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts2.Spaces.Search.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Search.Reply.GetHeaders, X.SearchSpacesResponse>
        }
    }
}

extension XContracts2.Spaces.Search: HTTP.Interface {}

extension XContracts2.Spaces.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/spaces/search"
        HTTP.Query.form(XContracts2.Spaces.Search.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Spaces.Search.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchSpacesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Spaces.Search.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchSpacesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Spaces.Search {
    public enum Request {}
}

extension XContracts2.Spaces.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var state: XContracts2.Spaces.Search.Request.GetQuery.State?
        public var maxResults: Int32?
        @Named("space.fields")
        public var spaceFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.SpaceFields>?
        public var expansions: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.UserFields>?
        @Named("topic.fields")
        public var topicFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.TopicFields>?

        public init(
            query: String,
            state: XContracts2.Spaces.Search.Request.GetQuery.State? = nil,
            maxResults: Int32? = nil,
            spaceFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.SpaceFields>? = nil,
            expansions: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.UserFields>? = nil,
            topicFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.TopicFields>? = nil
        ) {
            self.query = query
            self.state = state
            self.maxResults = maxResults
            self.spaceFields = spaceFields
            self.expansions = expansions
            self.userFields = userFields
            self.topicFields = topicFields
        }
    }
}

extension XContracts2.Spaces.Search {
    public enum Reply {}
}

extension XContracts2.Spaces.Search.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Spaces.Search.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Search.Request.GetQuery.SpaceFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Search.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Search.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Search.Request.GetQuery.TopicFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Search.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case scheduled
        case all
    }
}

extension XContracts2.Spaces.Search.Request.GetQuery {
    public enum SpaceFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case endedAt = "ended_at"
        case id
        case isTicketed = "is_ticketed"
        case lang
        case participantCount = "participant_count"
        case scheduledStart = "scheduled_start"
        case startedAt = "started_at"
        case state
        case subscriberCount = "subscriber_count"
        case title
        case updatedAt = "updated_at"
    }
}

extension XContracts2.Spaces.Search.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creatorId = "creator_id"
        case hostIds = "host_ids"
        case invitedUserIds = "invited_user_ids"
        case speakerIds = "speaker_ids"
        case topicIds = "topic_ids"
    }
}

extension XContracts2.Spaces.Search.Request.GetQuery {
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

extension XContracts2.Spaces.Search.Request.GetQuery {
    public enum TopicFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case description
        case id
        case name
    }
}

extension XContracts2.Spaces.Search.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Spaces.Search.Reply.GetHeaders {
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
