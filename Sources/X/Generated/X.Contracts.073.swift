public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Media.Upload {
    public struct Initialize: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat.Media.Upload {
    public var initialize: X.Path.Chat.Media.Upload.Initialize { .init(contract: contract) }
}

extension X.Path.Chat.Media.Upload.Initialize {
    public func create(conversationId: String, totalBytes: Int64) async throws(X.Failure) -> X.ChatMediaUploadInitializeResponse {
        try await self.contract.chat.media.upload.initialize.create(XContracts1.Chat.Media.Upload.Initialize.Request.Create(conversationId: conversationId, totalBytes: totalBytes)).body
    }

    public func createReply(
        conversationId: String,
        totalBytes: Int64
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Upload.Initialize.Reply.CreateHeaders, X.ChatMediaUploadInitializeResponse> {
        try await self.contract.chat.media.upload.initialize.create(XContracts1.Chat.Media.Upload.Initialize.Request.Create(conversationId: conversationId, totalBytes: totalBytes))
    }
}
