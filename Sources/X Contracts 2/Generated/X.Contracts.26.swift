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

extension XContracts2.Media.Amplify {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XContracts2.Media.Amplify.Posts.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Posts.Reply.CreateHeaders, X.AddPostToAmplifyProgramsResponse>
        }
    }
}

extension XContracts2.Media.Amplify.Posts: HTTP.Interface {}

extension XContracts2.Media.Amplify.Posts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/amplify/posts"
        HTTP.Body.json(XContracts2.Media.Amplify.Posts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Amplify.Posts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.AddPostToAmplifyProgramsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Amplify.Posts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.AddPostToAmplifyProgramsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Amplify.Posts {
    public enum Request {}
}

extension XContracts2.Media.Amplify.Posts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var postId: String
        public var programIds: [String]
        public var blockedAdvertiserIds: [String]?
        public var promotionEndsAt: String?

        public init(postId: String, programIds: [String], blockedAdvertiserIds: [String]? = nil, promotionEndsAt: String? = nil) {
            self.postId = postId
            self.programIds = programIds
            self.blockedAdvertiserIds = blockedAdvertiserIds
            self.promotionEndsAt = promotionEndsAt
        }
    }
}

extension XContracts2.Media.Amplify.Posts {
    public enum Reply {}
}

extension XContracts2.Media.Amplify.Posts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Amplify.Posts.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Amplify.Posts.Reply.CreateHeaders {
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
