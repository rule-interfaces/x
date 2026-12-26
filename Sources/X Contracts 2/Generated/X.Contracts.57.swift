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

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spaces: Spaces.Interface, Sendable {
        public protocol Interface {
            var by: XContracts2.Spaces.By { get }
            var search: XContracts2.Spaces.Search { get }
            var buyers: XContracts2.Spaces.Buyers { get }
            var tweets: XContracts2.Spaces.Tweets { get }
            func get(_ query: XContracts2.Spaces.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Reply.GetQueryHeaders, X.GetSpacesByIdsResponse>
            func get(id: String, _ query: XContracts2.Spaces.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Reply.GetIdHeaders, X.GetSpacesByIdResponse>
        }
    }
}

extension XContracts2.Spaces: HTTP.Interface {}

extension XContracts2.Spaces.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/spaces"
        HTTP.Query.form(XContracts2.Spaces.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Spaces.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetSpacesByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Spaces.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetSpacesByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Spaces.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/spaces"
        \.id
        HTTP.Query.form(XContracts2.Spaces.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Spaces.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetSpacesByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Spaces.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetSpacesByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Spaces {
    public enum Request {}
}

extension XContracts2.Spaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("space.fields")
        public var spaceFields: X.Joined<XContracts2.Spaces.Request.GetQuery.SpaceFields>?
        public var expansions: X.Joined<XContracts2.Spaces.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts2.Spaces.Request.GetQuery.UserFields>?
        @Named("topic.fields")
        public var topicFields: X.Joined<XContracts2.Spaces.Request.GetQuery.TopicFields>?

        public init(
            ids: X.Joined<String>,
            spaceFields: X.Joined<XContracts2.Spaces.Request.GetQuery.SpaceFields>? = nil,
            expansions: X.Joined<XContracts2.Spaces.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts2.Spaces.Request.GetQuery.UserFields>? = nil,
            topicFields: X.Joined<XContracts2.Spaces.Request.GetQuery.TopicFields>? = nil
        ) {
            self.ids = ids
            self.spaceFields = spaceFields
            self.expansions = expansions
            self.userFields = userFields
            self.topicFields = topicFields
        }
    }
}

extension XContracts2.Spaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("space.fields")
        public var spaceFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.SpaceFields>?
        public var expansions: X.Joined<XContracts2.Spaces.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.UserFields>?
        @Named("topic.fields")
        public var topicFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.TopicFields>?

        public init(
            spaceFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
            expansions: X.Joined<XContracts2.Spaces.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.UserFields>? = nil,
            topicFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.TopicFields>? = nil
        ) {
            self.spaceFields = spaceFields
            self.expansions = expansions
            self.userFields = userFields
            self.topicFields = topicFields
        }
    }
}

extension XContracts2.Spaces {
    public enum Reply {}
}

extension XContracts2.Spaces.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Spaces.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Spaces.Request.GetQuery.SpaceFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetQuery.TopicFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetQuery {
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

extension XContracts2.Spaces.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creatorId = "creator_id"
        case hostIds = "host_ids"
        case invitedUserIds = "invited_user_ids"
        case speakerIds = "speaker_ids"
        case topicIds = "topic_ids"
    }
}

extension XContracts2.Spaces.Request.GetQuery {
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

extension XContracts2.Spaces.Request.GetQuery {
    public enum TopicFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case description
        case id
        case name
    }
}

extension XContracts2.Spaces.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Spaces.Reply.GetQueryHeaders {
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

extension XContracts2.Spaces.Request.GetIdQuery.SpaceFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetIdQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetIdQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetIdQuery.TopicFields {
    public var description: String { rawValue }
}

extension XContracts2.Spaces.Request.GetIdQuery {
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

extension XContracts2.Spaces.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creatorId = "creator_id"
        case hostIds = "host_ids"
        case invitedUserIds = "invited_user_ids"
        case speakerIds = "speaker_ids"
        case topicIds = "topic_ids"
    }
}

extension XContracts2.Spaces.Request.GetIdQuery {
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

extension XContracts2.Spaces.Request.GetIdQuery {
    public enum TopicFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case description
        case id
        case name
    }
}

extension XContracts2.Spaces.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Spaces.Reply.GetIdHeaders {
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
