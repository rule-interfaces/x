public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Media.Upload {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Chat.Media.Upload.Initialize.Request.Create) async throws(X.Failure) -> X.ChatMediaUploadInitializeResponse
        }
    }
}

extension X.API.Chat.Media.Upload.Initialize: HTTP.Interface {}

extension X.API.Chat.Media.Upload.Initialize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/media/upload/initialize"
        HTTP.Body.json(X.API.Chat.Media.Upload.Initialize.Request.Create.self)
    }
}

extension X.API.Chat.Media.Upload.Initialize {
    public enum Request {}
}

extension X.API.Chat.Media.Upload.Initialize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var totalBytes: Int64

        public init(conversationId: String, totalBytes: Int64) {
            self.conversationId = conversationId
            self.totalBytes = totalBytes
        }
    }
}
