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
    public struct Spaces: Spaces.Interface, Sendable {
        public protocol Interface {
            var by: X.API.Spaces.By { get }
            var search: X.API.Spaces.Search { get }
            var buyers: X.API.Spaces.Buyers { get }
            var tweets: X.API.Spaces.Tweets { get }
            func get(_ query: X.API.Spaces.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Reply.GetQueryHeaders, X.GetSpacesByIdsResponse>
            func get(id: String, _ query: X.API.Spaces.Request.GetIdQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Reply.GetIdHeaders, X.GetSpacesByIdResponse>
        }
    }
}

extension X.API.Spaces: HTTP.Interface {}

extension X.API.Spaces.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/spaces"
        HTTP.Query.form(X.API.Spaces.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Spaces.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetSpacesByIdsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Spaces.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetSpacesByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Spaces.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/spaces"
        \.id
        HTTP.Query.form(X.API.Spaces.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Spaces.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetSpacesByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Spaces.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetSpacesByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Spaces {
    public enum Request {}
}

extension X.API.Spaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("space.fields")
        public var spaceFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.SpaceFields>?
        public var expansions: X.Joined<X.API.Spaces.Request.GetQueryQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.UserFields>?
        @Named("topic.fields")
        public var topicFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.TopicFields>?

        public init(
            ids: X.Joined<String>,
            spaceFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.SpaceFields>? = nil,
            expansions: X.Joined<X.API.Spaces.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.UserFields>? = nil,
            topicFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.TopicFields>? = nil
        ) {
            self.ids = ids
            self.spaceFields = spaceFields
            self.expansions = expansions
            self.userFields = userFields
            self.topicFields = topicFields
        }
    }
}

extension X.API.Spaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("space.fields")
        public var spaceFields: X.Joined<X.API.Spaces.Request.GetIdQuery.SpaceFields>?
        public var expansions: X.Joined<X.API.Spaces.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Spaces.Request.GetIdQuery.UserFields>?
        @Named("topic.fields")
        public var topicFields: X.Joined<X.API.Spaces.Request.GetIdQuery.TopicFields>?

        public init(
            spaceFields: X.Joined<X.API.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
            expansions: X.Joined<X.API.Spaces.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Spaces.Request.GetIdQuery.UserFields>? = nil,
            topicFields: X.Joined<X.API.Spaces.Request.GetIdQuery.TopicFields>? = nil
        ) {
            self.spaceFields = spaceFields
            self.expansions = expansions
            self.userFields = userFields
            self.topicFields = topicFields
        }
    }
}

extension X.API.Spaces {
    public enum Reply {}
}

extension X.API.Spaces.Reply {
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

extension X.API.Spaces.Reply {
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

extension X.API.Spaces.Request.GetQueryQuery {
    public enum SpaceFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Spaces.Request.GetQueryQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case creatorId = "creator_id"
        case hostIds = "host_ids"
        case invitedUserIds = "invited_user_ids"
        case speakerIds = "speaker_ids"
        case topicIds = "topic_ids"
    }
}

extension X.API.Spaces.Request.GetQueryQuery {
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

extension X.API.Spaces.Request.GetQueryQuery {
    public enum TopicFields: String, Hashable, Sendable, Form.Coded {
        case description
        case id
        case name
    }
}

extension X.API.Spaces.Request.GetIdQuery {
    public enum SpaceFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Spaces.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case creatorId = "creator_id"
        case hostIds = "host_ids"
        case invitedUserIds = "invited_user_ids"
        case speakerIds = "speaker_ids"
        case topicIds = "topic_ids"
    }
}

extension X.API.Spaces.Request.GetIdQuery {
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

extension X.API.Spaces.Request.GetIdQuery {
    public enum TopicFields: String, Hashable, Sendable, Form.Coded {
        case description
        case id
        case name
    }
}
