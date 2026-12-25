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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var followers: X.API.Lists.Followers { get }
            var members: X.API.Lists.Members { get }
            var tweets: X.API.Lists.Tweets { get }
            func create(_ request: X.API.Lists.Request.Create) async throws(X.Failure) -> X.CreateListsResponse
            func get(id: String, _ query: X.API.Lists.Request.GetQuery) async throws(X.Failure) -> X.GetListsByIdResponse
            func replace(id: String, _ request: X.API.Lists.Request.Replace) async throws(X.Failure) -> X.UpdateListsResponse
            func delete(id: String) async throws(X.Failure) -> X.DeleteListsResponse
        }
    }
}

extension X.API.Lists: HTTP.Interface {}

extension X.API.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/lists"
        HTTP.Body.json(X.API.Lists.Request.Create.self)
    }
}

extension X.API.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/lists"
        \.id
        HTTP.Query.form(X.API.Lists.Request.GetQuery.self)
    }
}

extension X.API.Lists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/lists"
        \.id
        HTTP.Body.json(X.API.Lists.Request.Replace.self)
    }
}

extension X.API.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/lists"
        \.id
    }
}

extension X.API.Lists {
    public enum Request {}
}

extension X.API.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var `private`: Bool?

        public init(name: String, description: String? = nil, private: Bool? = nil) {
            self.name = name
            self.description = description
            self.`private` = `private`
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("list.fields")
        public var listFields: X.Joined<X.API.Lists.Request.GetQuery.ListFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Lists.Request.GetQuery.UserFields>?

        public init(listFields: X.Joined<X.API.Lists.Request.GetQuery.ListFields>? = nil, expansions: X.Joined<String>? = nil, userFields: X.Joined<X.API.Lists.Request.GetQuery.UserFields>? = nil) {
            self.listFields = listFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var `private`: Bool?

        public init(description: String? = nil, name: String? = nil, private: Bool? = nil) {
            self.description = description
            self.name = name
            self.`private` = `private`
        }
    }
}

extension X.API.Lists.Request.GetQuery {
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

extension X.API.Lists.Request.GetQuery {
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
