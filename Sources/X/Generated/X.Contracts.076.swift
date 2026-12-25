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
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var followers: X.API.Lists.Followers { get }
            var members: X.API.Lists.Members { get }
            var tweets: X.API.Lists.Tweets { get }
            func create(_ request: X.API.Lists.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.CreateHeaders, X.CreateListsResponse>
            func get(id: String, _ query: X.API.Lists.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.GetHeaders, X.GetListsByIdResponse>
            func replace(id: String, _ request: X.API.Lists.Request.Replace) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.ReplaceHeaders, X.UpdateListsResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.DeleteHeaders, X.DeleteListsResponse>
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

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Lists.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateListsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Lists.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateListsResponse.coder)), or: X.Failure.refusal)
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

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Lists.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetListsByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Lists.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetListsByIdResponse.coder)), or: X.Failure.refusal)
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

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Lists.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateListsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Lists.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateListsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/lists"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Lists.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteListsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Lists.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteListsResponse.coder)), or: X.Failure.refusal)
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
}

extension X.API.Lists.Request {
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
}

extension X.API.Lists.Request {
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

extension X.API.Lists {
    public enum Reply {}
}

extension X.API.Lists.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var idempotencyReplayed: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, idempotencyReplayed: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.idempotencyReplayed = idempotencyReplayed
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "idempotency-replayed", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, idempotencyReplayed: values.idempotencyReplayed, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, idempotencyReplayed: idempotencyReplayed, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("idempotency-replayed")
            public var idempotencyReplayed: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, idempotencyReplayed: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.idempotencyReplayed = idempotencyReplayed
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Lists.Reply {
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

extension X.API.Lists.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Lists.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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
