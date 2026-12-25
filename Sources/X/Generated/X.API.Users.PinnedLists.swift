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
    public struct PinnedLists: PinnedLists.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Users.PinnedLists.Request.GetQuery) async throws(X.Failure) -> X.GetUsersPinnedListsResponse
            func create(id: String, _ request: X.API.Users.PinnedLists.Request.Create) async throws(X.Failure) -> X.PinListResponse
            func delete(id: String, listId: String) async throws(X.Failure) -> X.UnpinListResponse
        }
    }
}

extension X.API.Users.PinnedLists: HTTP.Interface {}

extension X.API.Users.PinnedLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "pinned_lists"
        HTTP.Query.form(X.API.Users.PinnedLists.Request.GetQuery.self)
    }
}

extension X.API.Users.PinnedLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "pinned_lists"
        HTTP.Body.json(X.API.Users.PinnedLists.Request.Create.self)
    }
}

extension X.API.Users.PinnedLists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "pinned_lists"
        \.listId
    }
}

extension X.API.Users.PinnedLists {
    public enum Request {}
}

extension X.API.Users.PinnedLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("list.fields")
        public var listFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.ListFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.UserFields>?

        public init(
            listFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.ListFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.UserFields>? = nil
        ) {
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

extension X.API.Users.PinnedLists.Request.GetQuery {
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

extension X.API.Users.PinnedLists.Request.GetQuery {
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
