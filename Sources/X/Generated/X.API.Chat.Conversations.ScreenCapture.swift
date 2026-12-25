public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScreenCapture: ScreenCapture.Interface, Sendable {
        public protocol Interface {
            func replace(id: String, _ request: X.API.Chat.Conversations.ScreenCapture.Request.Replace) async throws(X.Failure) -> X.UpdateChatConversationScreenCaptureResponse
        }
    }
}

extension X.API.Chat.Conversations.ScreenCapture: HTTP.Interface {}

extension X.API.Chat.Conversations.ScreenCapture.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        "screen_capture"
        HTTP.Body.json(X.API.Chat.Conversations.ScreenCapture.Request.Replace.self)
    }
}

extension X.API.Chat.Conversations.ScreenCapture {
    public enum Request {}
}

extension X.API.Chat.Conversations.ScreenCapture.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool?
        public var blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]?
        public var detection: Bool?
        public var detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]?

        public init(
            blocking: Bool? = nil,
            blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]? = nil,
            detection: Bool? = nil,
            detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]? = nil
        ) {
            self.blocking = blocking
            self.blockingActionSignatures = blockingActionSignatures
            self.detection = detection
            self.detectionActionSignatures = detectionActionSignatures
        }
    }
}
