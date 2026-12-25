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

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListMemberships: ListMemberships.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: X.API.Users.ListMemberships.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.ListMemberships.Reply.GetHeaders, X.GetUsersListMembershipsResponse>
        }
    }
}

extension X.API.Users.ListMemberships: HTTP.Interface {}

extension X.API.Users.ListMemberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "list_memberships"
        HTTP.Query.form(X.API.Users.ListMemberships.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.ListMemberships.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsersListMembershipsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.ListMemberships.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsersListMembershipsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.ListMemberships {
    public enum Request {}
}

extension X.API.Users.ListMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("list.fields")
        public var listFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.ListFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            listFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.ListFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.listFields = listFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension X.API.Users.ListMemberships {
    public enum Reply {}
}

extension X.API.Users.ListMemberships.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Users.ListMemberships.Request.GetQuery {
    public enum ListFields: String, Hashable, Sendable, Form.Coded {
        case createdAt = "created_at"
        case description
        case followerCount = "follower_count"
        case id
        case memberCount = "member_count"
        case name
        case `private`
    }
}

extension X.API.Users.ListMemberships.Request.GetQuery {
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
