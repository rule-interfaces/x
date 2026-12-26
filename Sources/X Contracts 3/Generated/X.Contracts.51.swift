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
public import X_Types
public import X_Types_1

extension XContracts3.Users.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func replace(
                id: String,
                broadcastId: String,
                _ request: XContracts3.Users.Broadcasts.State.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders, X.UpdateUserBroadcastStateResponse>
        }
    }
}

extension XContracts3.Users.Broadcasts.State: HTTP.Interface {}

extension XContracts3.Users.Broadcasts.State.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/users"
        \.id
        "broadcasts"
        \.broadcastId
        "state"
        HTTP.Body.json(XContracts3.Users.Broadcasts.State.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateUserBroadcastStateResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateUserBroadcastStateResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Broadcasts.State {
    public enum Request {}
}

extension XContracts3.Users.Broadcasts.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var chatOption: XContracts3.Users.Broadcasts.State.Request.Replace.ChatOption?
        public var locale: String?
        public var shouldNotTweet: XContracts3.Users.Broadcasts.State.Request.Replace.ShouldNotTweet?
        public var title: String?

        public init(
            state: String,
            chatOption: XContracts3.Users.Broadcasts.State.Request.Replace.ChatOption? = nil,
            locale: String? = nil,
            shouldNotTweet: XContracts3.Users.Broadcasts.State.Request.Replace.ShouldNotTweet? = nil,
            title: String? = nil
        ) {
            self.state = state
            self.chatOption = chatOption
            self.locale = locale
            self.shouldNotTweet = shouldNotTweet
            self.title = title
        }
    }
}

extension XContracts3.Users.Broadcasts.State {
    public enum Reply {}
}

extension XContracts3.Users.Broadcasts.State.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Broadcasts.State.Request.Replace.ChatOption {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension XContracts3.Users.Broadcasts.State.Request.Replace.ShouldNotTweet {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension XContracts3.Users.Broadcasts.State.Request.Replace {
    public enum ChatOption: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension XContracts3.Users.Broadcasts.State.Request.Replace {
    public enum ShouldNotTweet: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders {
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
