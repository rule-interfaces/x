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

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hidden: Hidden.Interface, Sendable {
        public protocol Interface {
            func replace(
                tweetId: String,
                _ request: XContracts3.Tweets.Hidden.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Hidden.Reply.ReplaceHeaders, X.HidePostsReplyResponse>
        }
    }
}

extension XContracts3.Tweets.Hidden: HTTP.Interface {}

extension XContracts3.Tweets.Hidden.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/tweets"
        \.tweetId
        "hidden"
        HTTP.Body.json(XContracts3.Tweets.Hidden.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Hidden.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.HidePostsReplyResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Hidden.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.HidePostsReplyResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Hidden {
    public enum Request {}
}

extension XContracts3.Tweets.Hidden.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool

        public init(hidden: Bool) {
            self.hidden = hidden
        }
    }
}

extension XContracts3.Tweets.Hidden {
    public enum Reply {}
}

extension XContracts3.Tweets.Hidden.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Hidden.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Hidden.Reply.ReplaceHeaders {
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
