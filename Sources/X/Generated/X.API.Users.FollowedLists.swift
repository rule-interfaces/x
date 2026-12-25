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
    public struct FollowedLists: FollowedLists.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Users.FollowedLists.Request.GetQuery) async throws(X.Failure) -> X.GetUsersFollowedListsResponse
            func create(id: String, _ request: X.API.Users.FollowedLists.Request.Create) async throws(X.Failure) -> X.FollowListResponse
            func delete(id: String, listId: String) async throws(X.Failure) -> X.UnfollowListResponse
        }
    }
}

extension X.API.Users.FollowedLists: HTTP.Interface {}

extension X.API.Users.FollowedLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "followed_lists"
        HTTP.Query.form(X.API.Users.FollowedLists.Request.GetQuery.self)
    }
}

extension X.API.Users.FollowedLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "followed_lists"
        HTTP.Body.json(X.API.Users.FollowedLists.Request.Create.self)
    }
}

extension X.API.Users.FollowedLists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "followed_lists"
        \.listId
    }
}

extension X.API.Users.FollowedLists {
    public enum Request {}
}

extension X.API.Users.FollowedLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("list.fields")
        public var listFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.ListFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            listFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.ListFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.listFields = listFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var listId: String

        public init(listId: String) {
            self.listId = listId
        }
    }
}

extension X.API.Users.FollowedLists.Request.GetQuery {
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

extension X.API.Users.FollowedLists.Request.GetQuery {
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
