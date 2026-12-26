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

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListMemberships: ListMemberships.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts3.Users.ListMemberships.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.ListMemberships.Reply.GetHeaders, X.GetUsersListMembershipsResponse>
        }
    }
}

extension XContracts3.Users.ListMemberships: HTTP.Interface {}

extension XContracts3.Users.ListMemberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "list_memberships"
        HTTP.Query.form(XContracts3.Users.ListMemberships.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.ListMemberships.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsersListMembershipsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.ListMemberships.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsersListMembershipsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.ListMemberships {
    public enum Request {}
}

extension XContracts3.Users.ListMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("list.fields")
        public var listFields: X.Joined<XContracts3.Users.ListMemberships.Request.GetQuery.ListFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts3.Users.ListMemberships.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            listFields: X.Joined<XContracts3.Users.ListMemberships.Request.GetQuery.ListFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<XContracts3.Users.ListMemberships.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.listFields = listFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension XContracts3.Users.ListMemberships {
    public enum Reply {}
}

extension XContracts3.Users.ListMemberships.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.ListMemberships.Request.GetQuery.ListFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.ListMemberships.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.ListMemberships.Request.GetQuery {
    public enum ListFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case description
        case followerCount = "follower_count"
        case id
        case memberCount = "member_count"
        case name
        case `private`
    }
}

extension XContracts3.Users.ListMemberships.Request.GetQuery {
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

extension XContracts3.Users.ListMemberships.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.ListMemberships.Reply.GetHeaders {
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
