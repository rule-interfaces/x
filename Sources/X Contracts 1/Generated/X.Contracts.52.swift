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
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts1.Chat.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: XContracts1.Chat.Media.Upload.Initialize { get }
            func append(
                id: String,
                _ request: XContracts1.Chat.Media.Upload.Request.Append
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Upload.Reply.AppendHeaders, X.ChatMediaUploadAppendResponse>
            func finalize(
                id: String,
                _ request: XContracts1.Chat.Media.Upload.Request.Finalize
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders, X.ChatMediaUploadFinalizeResponse>
        }
    }
}

extension XContracts1.Chat.Media.Upload: HTTP.Interface {}

extension XContracts1.Chat.Media.Upload.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/media/upload"
        \.id
        "append"
        HTTP.Body.multipart(XContracts1.Chat.Media.Upload.Request.Append.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Media.Upload.Reply.AppendHeaders>, HTTP.Reply.JSON<X.ChatMediaUploadAppendResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Media.Upload.Reply.AppendHeaders.self), HTTP.Reply.JSON(X.ChatMediaUploadAppendResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Media.Upload.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/media/upload"
        \.id
        "finalize"
        HTTP.Body.json(XContracts1.Chat.Media.Upload.Request.Finalize.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders>, HTTP.Reply.JSON<X.ChatMediaUploadFinalizeResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders.self), HTTP.Reply.JSON(X.ChatMediaUploadFinalizeResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Media.Upload {
    public enum Request {}
}

extension XContracts1.Chat.Media.Upload.Request {
    public struct Append: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var media: HTTP.Body.Multipart.File
        public var conversationId: String
        public var mediaHashKey: String
        public var segmentIndex: Int64

        public init(media: HTTP.Body.Multipart.File, conversationId: String, mediaHashKey: String, segmentIndex: Int64) {
            self.media = media
            self.conversationId = conversationId
            self.mediaHashKey = mediaHashKey
            self.segmentIndex = segmentIndex
        }
    }
}

extension XContracts1.Chat.Media.Upload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Finalize: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var mediaHashKey: String
        public var numParts: String
        public var messageId: String?
        public var ttlMsec: String?

        public init(conversationId: String, mediaHashKey: String, numParts: String, messageId: String? = nil, ttlMsec: String? = nil) {
            self.conversationId = conversationId
            self.mediaHashKey = mediaHashKey
            self.numParts = numParts
            self.messageId = messageId
            self.ttlMsec = ttlMsec
        }
    }
}

extension XContracts1.Chat.Media.Upload {
    public enum Reply {}
}

extension XContracts1.Chat.Media.Upload.Reply {
    public struct AppendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Media.Upload.Reply {
    public struct FinalizeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Media.Upload.Request.Append {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let media = files["media"]?.first else { return nil }
        self.init(media: media, conversationId: values.conversationId, mediaHashKey: values.mediaHashKey, segmentIndex: values.segmentIndex)
    }

    public var values: Values { .init(conversationId: conversationId, mediaHashKey: mediaHashKey, segmentIndex: segmentIndex) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["media"] = [media]
        return parts
    }
}

extension XContracts1.Chat.Media.Upload.Request.Append {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var conversationId: String
        public var mediaHashKey: String
        public var segmentIndex: Int64

        public init(conversationId: String, mediaHashKey: String, segmentIndex: Int64) {
            self.conversationId = conversationId
            self.mediaHashKey = mediaHashKey
            self.segmentIndex = segmentIndex
        }
    }
}

extension XContracts1.Chat.Media.Upload.Reply.AppendHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Media.Upload.Reply.AppendHeaders {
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

extension XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders {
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
