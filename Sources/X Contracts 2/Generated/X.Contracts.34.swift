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

extension XContracts2.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subtitles: Subtitles.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XContracts2.Media.Subtitles.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Subtitles.Reply.CreateHeaders, X.CreateMediaSubtitlesResponse>
            func delete(
                _ request: XContracts2.Media.Subtitles.Request.Delete
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Subtitles.Reply.DeleteHeaders, X.DeleteMediaSubtitlesResponse>
        }
    }
}

extension XContracts2.Media.Subtitles: HTTP.Interface {}

extension XContracts2.Media.Subtitles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/subtitles"
        HTTP.Body.json(XContracts2.Media.Subtitles.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Subtitles.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateMediaSubtitlesResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Subtitles.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateMediaSubtitlesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Subtitles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/media/subtitles"
        HTTP.Body.json(XContracts2.Media.Subtitles.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Subtitles.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteMediaSubtitlesResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Subtitles.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteMediaSubtitlesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Subtitles {
    public enum Request {}
}

extension XContracts2.Media.Subtitles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mediaCategory: XContracts2.Media.Subtitles.Request.Create.MediaCategory
        public var subtitles: X.CreateMediaSubtitlesSubtitles

        public init(id: String, mediaCategory: XContracts2.Media.Subtitles.Request.Create.MediaCategory, subtitles: X.CreateMediaSubtitlesSubtitles) {
            self.id = id
            self.mediaCategory = mediaCategory
            self.subtitles = subtitles
        }
    }
}

extension XContracts2.Media.Subtitles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var languageCode: String
        public var mediaCategory: String

        public init(id: String, languageCode: String, mediaCategory: String) {
            self.id = id
            self.languageCode = languageCode
            self.mediaCategory = mediaCategory
        }
    }
}

extension XContracts2.Media.Subtitles {
    public enum Reply {}
}

extension XContracts2.Media.Subtitles.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Subtitles.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Subtitles.Request.Create.MediaCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AmplifyVideo": .amplifyVideo
            case "TweetVideo": .tweetVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amplifyVideo: "AmplifyVideo"
        case .tweetVideo: "TweetVideo"
        case .other(let value): value
        }
    }
}

extension XContracts2.Media.Subtitles.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amplifyVideo
        case tweetVideo
        case other(String)
    }
}

extension XContracts2.Media.Subtitles.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Subtitles.Reply.CreateHeaders {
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

extension XContracts2.Media.Subtitles.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Subtitles.Reply.DeleteHeaders {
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
