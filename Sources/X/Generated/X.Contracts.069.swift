public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct ScreenCapture: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var screenCapture: X.Path.Chat.Conversations.Item.ScreenCapture { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.ScreenCapture {
    public func replace(
        blocking: Bool? = nil,
        blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]? = nil,
        detection: Bool? = nil,
        detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]? = nil
    ) async throws(X.Failure) -> X.UpdateChatConversationScreenCaptureResponse {
        try await self.contract.chat.conversations.screenCapture.replace(
            id: self.id,
            XContracts1.Chat.Conversations.ScreenCapture.Request.Replace(
                blocking: blocking,
                blockingActionSignatures: blockingActionSignatures,
                detection: detection,
                detectionActionSignatures: detectionActionSignatures
            )
        ).body
    }

    public func replaceReply(
        blocking: Bool? = nil,
        blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]? = nil,
        detection: Bool? = nil,
        detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.ScreenCapture.Reply.ReplaceHeaders, X.UpdateChatConversationScreenCaptureResponse> {
        try await self.contract.chat.conversations.screenCapture.replace(
            id: self.id,
            XContracts1.Chat.Conversations.ScreenCapture.Request.Replace(
                blocking: blocking,
                blockingActionSignatures: blockingActionSignatures,
                detection: detection,
                detectionActionSignatures: detectionActionSignatures
            )
        )
    }
}
