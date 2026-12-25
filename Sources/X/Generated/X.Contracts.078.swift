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

extension X.API.Media.Amplify.Programs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func get(programId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Amplify.Programs.Posts.Reply.GetHeaders, X.GetAmplifyProgramPostsResponse>
        }
    }
}

extension X.API.Media.Amplify.Programs.Posts: HTTP.Interface {}

extension X.API.Media.Amplify.Programs.Posts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
        \.programId
        "posts"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Amplify.Programs.Posts.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetAmplifyProgramPostsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Amplify.Programs.Posts.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetAmplifyProgramPostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Amplify.Programs.Posts {
    public enum Reply {}
}

extension X.API.Media.Amplify.Programs.Posts.Reply {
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
