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
public import X_Types
public import X_Types_1

extension XContracts2.Media.Amplify {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Programs: Programs.Interface, Sendable {
        public protocol Interface {
            var posts: XContracts2.Media.Amplify.Programs.Posts { get }
            func get() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Programs.Reply.GetHeaders, X.GetAmplifyProgramsResponse>
            func get(programId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders, X.GetAmplifyProgramResponse>
        }
    }
}

extension XContracts2.Media.Amplify.Programs: HTTP.Interface {}

extension XContracts2.Media.Amplify.Programs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Amplify.Programs.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetAmplifyProgramsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Amplify.Programs.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetAmplifyProgramsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Amplify.Programs.GetProgramId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
        \.programId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders>, HTTP.Reply.JSON<X.GetAmplifyProgramResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders.self), HTTP.Reply.JSON(X.GetAmplifyProgramResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Amplify.Programs {
    public enum Reply {}
}

extension XContracts2.Media.Amplify.Programs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Amplify.Programs.Reply {
    public struct GetProgramIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Amplify.Programs.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Amplify.Programs.Reply.GetHeaders {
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

extension XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders {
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
