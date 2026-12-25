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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var amplify: X.API.Media.Amplify { get }
            var analytics: X.API.Media.Analytics { get }
            var library: X.API.Media.Library { get }
            var metadata: X.API.Media.Metadata { get }
            var subtitles: X.API.Media.Subtitles { get }
            var upload: X.API.Media.Upload { get }
            func get(_ query: X.API.Media.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Reply.GetQueryHeaders, X.GetMediaByMediaKeysResponse>
            func get(mediaKey: String, _ query: X.API.Media.Request.GetMediaKeyQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Reply.GetMediaKeyHeaders, X.GetMediaByMediaKeyResponse>
        }
    }
}

extension X.API.Media: HTTP.Interface {}

extension X.API.Media.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media"
        HTTP.Query.form(X.API.Media.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetMediaByMediaKeysResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetMediaByMediaKeysResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.GetMediaKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media"
        \.mediaKey
        HTTP.Query.form(X.API.Media.Request.GetMediaKeyQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Reply.GetMediaKeyHeaders>, HTTP.Reply.JSON<X.GetMediaByMediaKeyResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Reply.GetMediaKeyHeaders.self), HTTP.Reply.JSON(X.GetMediaByMediaKeyResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media {
    public enum Request {}
}

extension X.API.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var mediaKeys: X.Joined<String>
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Media.Request.GetQueryQuery.MediaFields>?

        public init(mediaKeys: X.Joined<String>, mediaFields: X.Joined<X.API.Media.Request.GetQueryQuery.MediaFields>? = nil) {
            self.mediaKeys = mediaKeys
            self.mediaFields = mediaFields
        }
    }
}

extension X.API.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMediaKeyQuery: Hashable, Sendable, Form.Coded {
        @Named("media.fields")
        public var mediaFields: X.Joined<X.API.Media.Request.GetMediaKeyQuery.MediaFields>?

        public init(mediaFields: X.Joined<X.API.Media.Request.GetMediaKeyQuery.MediaFields>? = nil) {
            self.mediaFields = mediaFields
        }
    }
}

extension X.API.Media {
    public enum Reply {}
}

extension X.API.Media.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Media.Reply {
    public struct GetMediaKeyHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Media.Request.GetQueryQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Media.Request.GetMediaKeyQuery {
    public enum MediaFields: String, Hashable, Sendable, Form.Coded {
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
