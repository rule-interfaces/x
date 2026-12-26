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

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var amplify: XContracts2.Media.Amplify { get }
            var analytics: XContracts2.Media.Analytics { get }
            var library: XContracts2.Media.Library { get }
            var metadata: XContracts2.Media.Metadata { get }
            var subtitles: XContracts2.Media.Subtitles { get }
            var upload: XContracts2.Media.Upload { get }
            func get(_ query: XContracts2.Media.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Reply.GetQueryHeaders, X.GetMediaByMediaKeysResponse>
            func get(
                mediaKey: String,
                _ query: XContracts2.Media.Request.GetMediaKeyQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Reply.GetMediaKeyHeaders, X.GetMediaByMediaKeyResponse>
        }
    }
}

extension XContracts2.Media: HTTP.Interface {}

extension XContracts2.Media.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media"
        HTTP.Query.form(XContracts2.Media.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetMediaByMediaKeysResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetMediaByMediaKeysResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.GetMediaKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media"
        \.mediaKey
        HTTP.Query.form(XContracts2.Media.Request.GetMediaKeyQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Reply.GetMediaKeyHeaders>, HTTP.Reply.JSON<X.GetMediaByMediaKeyResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Reply.GetMediaKeyHeaders.self), HTTP.Reply.JSON(X.GetMediaByMediaKeyResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media {
    public enum Request {}
}

extension XContracts2.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mediaKeys: X.Joined<String>
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts2.Media.Request.GetQuery.MediaFields>?

        public init(mediaKeys: X.Joined<String>, mediaFields: X.Joined<XContracts2.Media.Request.GetQuery.MediaFields>? = nil) {
            self.mediaKeys = mediaKeys
            self.mediaFields = mediaFields
        }
    }
}

extension XContracts2.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMediaKeyQuery: Hashable, Sendable, Form.Coded {
        @Named("media.fields")
        public var mediaFields: X.Joined<XContracts2.Media.Request.GetMediaKeyQuery.MediaFields>?

        public init(mediaFields: X.Joined<XContracts2.Media.Request.GetMediaKeyQuery.MediaFields>? = nil) {
            self.mediaFields = mediaFields
        }
    }
}

extension XContracts2.Media {
    public enum Reply {}
}

extension XContracts2.Media.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Reply {
    public struct GetMediaKeyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Request.GetQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts2.Media.Request.GetQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case altText = "alt_text"
        case durationMs = "duration_ms"
        case height
        case mediaKey = "media_key"
        case nonPublicMetrics = "non_public_metrics"
        case organicMetrics = "organic_metrics"
        case previewImageUrl = "preview_image_url"
        case promotedMetrics = "promoted_metrics"
        case publicMetrics = "public_metrics"
        case revenue
        case type
        case url
        case variants
        case width
    }
}

extension XContracts2.Media.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Reply.GetQueryHeaders {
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

extension XContracts2.Media.Request.GetMediaKeyQuery.MediaFields {
    public var description: String { rawValue }
}

extension XContracts2.Media.Request.GetMediaKeyQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case altText = "alt_text"
        case durationMs = "duration_ms"
        case height
        case mediaKey = "media_key"
        case nonPublicMetrics = "non_public_metrics"
        case organicMetrics = "organic_metrics"
        case previewImageUrl = "preview_image_url"
        case promotedMetrics = "promoted_metrics"
        case publicMetrics = "public_metrics"
        case revenue
        case type
        case url
        case variants
        case width
    }
}

extension XContracts2.Media.Reply.GetMediaKeyHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Reply.GetMediaKeyHeaders {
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
