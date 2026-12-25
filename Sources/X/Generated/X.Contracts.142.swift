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

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hidden: Hidden.Interface, Sendable {
        public protocol Interface {
            func replace(
                tweetId: String,
                _ request: X.API.Tweets.Hidden.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Hidden.Reply.ReplaceHeaders, X.HidePostsReplyResponse>
        }
    }
}

extension X.API.Tweets.Hidden: HTTP.Interface {}

extension X.API.Tweets.Hidden.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/tweets"
        \.tweetId
        "hidden"
        HTTP.Body.json(X.API.Tweets.Hidden.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Hidden.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.HidePostsReplyResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Hidden.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.HidePostsReplyResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets.Hidden {
    public enum Request {}
}

extension X.API.Tweets.Hidden.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool

        public init(hidden: Bool) {
            self.hidden = hidden
        }
    }
}

extension X.API.Tweets.Hidden {
    public enum Reply {}
}

extension X.API.Tweets.Hidden.Reply {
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
