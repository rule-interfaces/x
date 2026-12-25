import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: X.API.Media.Upload.Initialize { get }
            func get(_ query: X.API.Media.Upload.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Upload.Reply.GetHeaders, X.GetMediaUploadStatusResponse>
            func create(_ request: X.API.Media.Upload.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Upload.Reply.CreateHeaders, X.MediaUploadResponse>
            func append(id: String, _ request: X.API.Media.Upload.Request.Append) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Upload.Reply.AppendHeaders, X.AppendMediaUploadResponse>
            func finalize(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Upload.Reply.FinalizeHeaders, X.FinalizeMediaUploadResponse>
        }
    }
}

extension X.API.Media.Upload: HTTP.Interface {}

extension X.API.Media.Upload.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/upload"
        HTTP.Query.form(X.API.Media.Upload.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Upload.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetMediaUploadStatusResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Upload.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetMediaUploadStatusResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        HTTP.Body.json(X.API.Media.Upload.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Upload.Reply.CreateHeaders>, HTTP.Reply.JSON<X.MediaUploadResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Upload.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.MediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Upload.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "append"
        HTTP.Body.json(X.API.Media.Upload.Request.Append.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Upload.Reply.AppendHeaders>, HTTP.Reply.JSON<X.AppendMediaUploadResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Upload.Reply.AppendHeaders.self), HTTP.Reply.JSON(X.AppendMediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Upload.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "finalize"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Upload.Reply.FinalizeHeaders>, HTTP.Reply.JSON<X.FinalizeMediaUploadResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Upload.Reply.FinalizeHeaders.self), HTTP.Reply.JSON(X.FinalizeMediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Upload {
    public enum Request {}
}

extension X.API.Media.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mediaId: String
        public var command: String?

        public init(mediaId: String, command: String? = nil) {
            self.mediaId = mediaId
            self.command = command
        }
    }
}

extension X.API.Media.Upload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var media: X.API.Media.Upload.Request.Create.Media
        public var mediaCategory: X.API.Media.Upload.Request.Create.MediaCategory
        public var additionalOwners: String?

        public init(media: X.API.Media.Upload.Request.Create.Media, mediaCategory: X.API.Media.Upload.Request.Create.MediaCategory, additionalOwners: String? = nil) {
            self.media = media
            self.mediaCategory = mediaCategory
            self.additionalOwners = additionalOwners
        }
    }
}

extension X.API.Media.Upload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Append: Hashable, Sendable, JSON.Coded {
        public var media: X.API.Media.Upload.Request.Append.Media
        public var segmentIndex: Int64

        public init(media: X.API.Media.Upload.Request.Append.Media, segmentIndex: Int64) {
            self.media = media
            self.segmentIndex = segmentIndex
        }
    }
}

extension X.API.Media.Upload {
    public enum Reply {}
}

extension X.API.Media.Upload.Reply {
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

extension X.API.Media.Upload.Reply {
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

extension X.API.Media.Upload.Reply {
    public struct AppendHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Media.Upload.Reply {
    public struct FinalizeHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Media.Upload.Request.Create {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString {
                        do throws(JSON.Error) { return .text(try String.coder.parse(json: json)) } catch {}
                    }
                    if json.isString { return .textValue(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try IETF.RFC.`4648`.Base64.Bytes.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.API.Media.Upload.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case tweetImage
        case tweetVideo
        case tweetGif
        case dmImage
        case dmVideo
        case dmGif
        case subtitles
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "tweet_image": .tweetImage
                case "tweet_video": .tweetVideo
                case "tweet_gif": .tweetGif
                case "dm_image": .dmImage
                case "dm_video": .dmVideo
                case "dm_gif": .dmGif
                case "subtitles": .subtitles
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .tweetImage: "tweet_image"
            case .tweetVideo: "tweet_video"
            case .tweetGif: "tweet_gif"
            case .dmImage: "dm_image"
            case .dmVideo: "dm_video"
            case .dmGif: "dm_gif"
            case .subtitles: "subtitles"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Media.Upload.Request.Append {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString {
                        do throws(JSON.Error) { return .text(try String.coder.parse(json: json)) } catch {}
                    }
                    if json.isString { return .textValue(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try IETF.RFC.`4648`.Base64.Bytes.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
