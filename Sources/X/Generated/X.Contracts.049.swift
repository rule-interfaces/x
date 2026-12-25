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

extension X.API.Chat.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: X.API.Chat.Media.Upload.Initialize { get }
            func append(
                id: String,
                _ request: X.API.Chat.Media.Upload.Request.Append
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Upload.Reply.AppendHeaders, X.ChatMediaUploadAppendResponse>
            func finalize(
                id: String,
                _ request: X.API.Chat.Media.Upload.Request.Finalize
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Upload.Reply.FinalizeHeaders, X.ChatMediaUploadFinalizeResponse>
        }
    }
}

extension X.API.Chat.Media.Upload: HTTP.Interface {}

extension X.API.Chat.Media.Upload.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/media/upload"
        \.id
        "append"
        HTTP.Body.json(X.API.Chat.Media.Upload.Request.Append.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Media.Upload.Reply.AppendHeaders>, HTTP.Reply.JSON<X.ChatMediaUploadAppendResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Media.Upload.Reply.AppendHeaders.self), HTTP.Reply.JSON(X.ChatMediaUploadAppendResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Media.Upload.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/media/upload"
        \.id
        "finalize"
        HTTP.Body.json(X.API.Chat.Media.Upload.Request.Finalize.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Media.Upload.Reply.FinalizeHeaders>, HTTP.Reply.JSON<X.ChatMediaUploadFinalizeResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Media.Upload.Reply.FinalizeHeaders.self), HTTP.Reply.JSON(X.ChatMediaUploadFinalizeResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Media.Upload {
    public enum Request {}
}

extension X.API.Chat.Media.Upload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Append: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var media: X.API.Chat.Media.Upload.Request.Append.Media
        public var mediaHashKey: String
        public var segmentIndex: Int64

        public init(conversationId: String, media: X.API.Chat.Media.Upload.Request.Append.Media, mediaHashKey: String, segmentIndex: Int64) {
            self.conversationId = conversationId
            self.media = media
            self.mediaHashKey = mediaHashKey
            self.segmentIndex = segmentIndex
        }
    }
}

extension X.API.Chat.Media.Upload.Request {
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

extension X.API.Chat.Media.Upload {
    public enum Reply {}
}

extension X.API.Chat.Media.Upload.Reply {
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

extension X.API.Chat.Media.Upload.Reply {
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

extension X.API.Chat.Media.Upload.Request.Append {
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
