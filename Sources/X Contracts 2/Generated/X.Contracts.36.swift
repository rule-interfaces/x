import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import X_Types
public import X_Types_1

extension XContracts2.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: XContracts2.Media.Upload.Initialize { get }
            func get(_ query: XContracts2.Media.Upload.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.GetHeaders, X.GetMediaUploadStatusResponse>
            func create(_ request: XContracts2.Media.Upload.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.CreateHeaders, X.MediaUploadResponse>
            func append(
                id: String,
                _ request: XContracts2.Media.Upload.Request.Append
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.AppendHeaders, X.AppendMediaUploadResponse>
            func finalize(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.FinalizeHeaders, X.FinalizeMediaUploadResponse>
        }
    }
}

extension XContracts2.Media.Upload: HTTP.Interface {}

extension XContracts2.Media.Upload.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/upload"
        HTTP.Query.form(XContracts2.Media.Upload.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Upload.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetMediaUploadStatusResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Upload.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetMediaUploadStatusResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        HTTP.Body.multipart(XContracts2.Media.Upload.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Upload.Reply.CreateHeaders>, HTTP.Reply.JSON<X.MediaUploadResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Upload.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.MediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Upload.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "append"
        HTTP.Body.multipart(XContracts2.Media.Upload.Request.Append.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Upload.Reply.AppendHeaders>, HTTP.Reply.JSON<X.AppendMediaUploadResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Upload.Reply.AppendHeaders.self), HTTP.Reply.JSON(X.AppendMediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Upload.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "finalize"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Upload.Reply.FinalizeHeaders>, HTTP.Reply.JSON<X.FinalizeMediaUploadResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Upload.Reply.FinalizeHeaders.self), HTTP.Reply.JSON(X.FinalizeMediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Upload {
    public enum Request {}
}

extension XContracts2.Media.Upload.Request {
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

extension XContracts2.Media.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var media: HTTP.Body.Multipart.File
        public var mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory
        public var additionalOwners: String?

        public init(media: HTTP.Body.Multipart.File, mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory, additionalOwners: String? = nil) {
            self.media = media
            self.mediaCategory = mediaCategory
            self.additionalOwners = additionalOwners
        }
    }
}

extension XContracts2.Media.Upload.Request {
    public struct Append: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var media: HTTP.Body.Multipart.File
        public var segmentIndex: Int64

        public init(media: HTTP.Body.Multipart.File, segmentIndex: Int64) {
            self.media = media
            self.segmentIndex = segmentIndex
        }
    }
}

extension XContracts2.Media.Upload {
    public enum Reply {}
}

extension XContracts2.Media.Upload.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Upload.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Upload.Reply {
    public struct AppendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Upload.Reply {
    public struct FinalizeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Upload.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Upload.Reply.GetHeaders {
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

extension XContracts2.Media.Upload.Request.Create.Values.MediaCategory {
    public var description: String { rawValue }
}

extension XContracts2.Media.Upload.Request.Create.Values {
    public enum MediaCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tweetImage = "tweet_image"
        case tweetVideo = "tweet_video"
        case tweetGif = "tweet_gif"
        case dmImage = "dm_image"
        case dmVideo = "dm_video"
        case dmGif = "dm_gif"
        case subtitles
    }
}

extension XContracts2.Media.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let media = files["media"]?.first else { return nil }
        self.init(media: media, mediaCategory: values.mediaCategory, additionalOwners: values.additionalOwners)
    }

    public var values: Values { .init(mediaCategory: mediaCategory, additionalOwners: additionalOwners) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["media"] = [media]
        return parts
    }
}

extension XContracts2.Media.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory
        public var additionalOwners: String?

        public init(mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory, additionalOwners: String? = nil) {
            self.mediaCategory = mediaCategory
            self.additionalOwners = additionalOwners
        }
    }
}

extension XContracts2.Media.Upload.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Upload.Reply.CreateHeaders {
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

extension XContracts2.Media.Upload.Request.Append {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let media = files["media"]?.first else { return nil }
        self.init(media: media, segmentIndex: values.segmentIndex)
    }

    public var values: Values { .init(segmentIndex: segmentIndex) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["media"] = [media]
        return parts
    }
}

extension XContracts2.Media.Upload.Request.Append {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var segmentIndex: Int64

        public init(segmentIndex: Int64) {
            self.segmentIndex = segmentIndex
        }
    }
}

extension XContracts2.Media.Upload.Reply.AppendHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Upload.Reply.AppendHeaders {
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

extension XContracts2.Media.Upload.Reply.FinalizeHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Upload.Reply.FinalizeHeaders {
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
