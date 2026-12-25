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
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var calendar: X.API.Calls.Calendar { get }
            var scheduled: X.API.Calls.Scheduled { get }
            func create(_ request: X.API.Calls.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Reply.CreateHeaders, X.CreateCallResponse>
            func get(id: String, _ query: X.API.Calls.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Reply.GetHeaders, X.GetCallResponse>
            func join(id: String, _ request: X.API.Calls.Request.Join) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Reply.JoinHeaders, X.JoinCallResponse>
            func leave(id: String, _ request: X.API.Calls.Request.Leave) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Reply.LeaveHeaders, X.LeaveCallResponse>
        }
    }
}

extension X.API.Calls: HTTP.Interface {}

extension X.API.Calls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls"
        HTTP.Body.json(X.API.Calls.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateCallResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/calls"
        \.id
        HTTP.Query.form(X.API.Calls.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetCallResponse.Codec>>, X.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Join: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls"
        \.id
        "join"
        HTTP.Body.json(X.API.Calls.Request.Join.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Reply.JoinHeaders>, HTTP.Reply.JSON<X.JoinCallResponse.Codec>>, X.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Reply.JoinHeaders.self), HTTP.Reply.JSON(X.JoinCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Leave: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls"
        \.id
        "leave"
        HTTP.Body.json(X.API.Calls.Request.Leave.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Reply.LeaveHeaders>, HTTP.Reply.JSON<X.LeaveCallResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Reply.LeaveHeaders.self), HTTP.Reply.JSON(X.LeaveCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls {
    public enum Request {}
}

extension X.API.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var audioOnly: Bool?
        public var conversationId: String?
        public var joinPolicy: X.API.Calls.Request.Create.JoinPolicy?
        public var title: String?

        public init(audioOnly: Bool? = nil, conversationId: String? = nil, joinPolicy: X.API.Calls.Request.Create.JoinPolicy? = nil, title: String? = nil) {
            self.audioOnly = audioOnly
            self.conversationId = conversationId
            self.joinPolicy = joinPolicy
            self.title = title
        }
    }
}

extension X.API.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("call.fields")
        public var callFields: X.Joined<X.API.Calls.Request.GetQuery.CallFields>?
        public var expansions: X.Joined<String>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Calls.Request.GetQuery.UserFields>?

        public init(callFields: X.Joined<X.API.Calls.Request.GetQuery.CallFields>? = nil, expansions: X.Joined<String>? = nil, userFields: X.Joined<X.API.Calls.Request.GetQuery.UserFields>? = nil) {
            self.callFields = callFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension X.API.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Join: Hashable, Sendable, JSON.Coded {
        public var guest: X.JoinCallGuest?
        public var media: X.JoinCallMedia?

        public init(guest: X.JoinCallGuest? = nil, media: X.JoinCallMedia? = nil) {
            self.guest = guest
            self.media = media
        }
    }
}

extension X.API.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Leave: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
        }
    }
}

extension X.API.Calls {
    public enum Reply {}
}

extension X.API.Calls.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Calls.Reply {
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

extension X.API.Calls.Reply {
    public struct JoinHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Calls.Reply {
    public struct LeaveHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Calls.Request.Create {
    public enum JoinPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case open
        case closed
        case trusted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "open": .open
                case "closed": .closed
                case "trusted": .trusted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .open: "open"
            case .closed: "closed"
            case .trusted: "trusted"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Calls.Request.GetQuery {
    public enum CallFields: String, Hashable, Sendable, Form.Coded {
        case conversationId = "conversation_id"
        case createdAt = "created_at"
        case id
        case joinPolicy = "join_policy"
        case joinUrl = "join_url"
        case participantCount = "participant_count"
        case title
        case viewerMayJoin = "viewer_may_join"
    }
}

extension X.API.Calls.Request.GetQuery {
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
