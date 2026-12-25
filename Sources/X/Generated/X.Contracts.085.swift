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

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subtitles: Subtitles.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Media.Subtitles.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Subtitles.Reply.CreateHeaders, X.CreateMediaSubtitlesResponse>
            func delete(_ request: X.API.Media.Subtitles.Request.Delete) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Subtitles.Reply.DeleteHeaders, X.DeleteMediaSubtitlesResponse>
        }
    }
}

extension X.API.Media.Subtitles: HTTP.Interface {}

extension X.API.Media.Subtitles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/subtitles"
        HTTP.Body.json(X.API.Media.Subtitles.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Subtitles.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateMediaSubtitlesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Subtitles.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateMediaSubtitlesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Subtitles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/media/subtitles"
        HTTP.Body.json(X.API.Media.Subtitles.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Subtitles.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteMediaSubtitlesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Subtitles.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteMediaSubtitlesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Subtitles {
    public enum Request {}
}

extension X.API.Media.Subtitles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mediaCategory: X.API.Media.Subtitles.Request.Create.MediaCategory
        public var subtitles: X.CreateMediaSubtitlesSubtitles

        public init(id: String, mediaCategory: X.API.Media.Subtitles.Request.Create.MediaCategory, subtitles: X.CreateMediaSubtitlesSubtitles) {
            self.id = id
            self.mediaCategory = mediaCategory
            self.subtitles = subtitles
        }
    }
}

extension X.API.Media.Subtitles.Request {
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

extension X.API.Media.Subtitles {
    public enum Reply {}
}

extension X.API.Media.Subtitles.Reply {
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

extension X.API.Media.Subtitles.Reply {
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

extension X.API.Media.Subtitles.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case amplifyVideo
        case tweetVideo
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "AmplifyVideo": .amplifyVideo
                case "TweetVideo": .tweetVideo
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .amplifyVideo: "AmplifyVideo"
            case .tweetVideo: "TweetVideo"
            case .other(let value): value
            }
        }
    }
}
