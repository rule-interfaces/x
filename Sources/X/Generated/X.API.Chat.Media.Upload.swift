public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: X.API.Chat.Media.Upload.Initialize { get }
            func append(id: String, _ request: X.API.Chat.Media.Upload.Request.Append) async throws(X.Failure) -> X.ChatMediaUploadAppendResponse
            func finalize(id: String, _ request: X.API.Chat.Media.Upload.Request.Finalize) async throws(X.Failure) -> X.ChatMediaUploadFinalizeResponse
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

extension X.API.Chat.Media.Upload.Request.Append {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(String)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString { return .textValue(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
