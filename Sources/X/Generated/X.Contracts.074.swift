public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Media.Upload {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Media.Upload {
    public func callAsFunction(_ id: String) -> X.Path.Chat.Media.Upload.Item { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Media.Upload.Item {
    public func append(media: HTTP.Body.Multipart.File, conversationId: String, mediaHashKey: String, segmentIndex: Int64) async throws(X.Failure) -> X.ChatMediaUploadAppendResponse {
        try await self.contract.chat.media.upload.append(
            id: self.id,
            XContracts1.Chat.Media.Upload.Request.Append(media: media, conversationId: conversationId, mediaHashKey: mediaHashKey, segmentIndex: segmentIndex)
        ).body
    }

    public func finalize(
        conversationId: String,
        mediaHashKey: String,
        numParts: String,
        messageId: String? = nil,
        ttlMsec: String? = nil
    ) async throws(X.Failure) -> X.ChatMediaUploadFinalizeResponse {
        try await self.contract.chat.media.upload.finalize(
            id: self.id,
            XContracts1.Chat.Media.Upload.Request.Finalize(conversationId: conversationId, mediaHashKey: mediaHashKey, numParts: numParts, messageId: messageId, ttlMsec: ttlMsec)
        ).body
    }

    public func appendReply(
        media: HTTP.Body.Multipart.File,
        conversationId: String,
        mediaHashKey: String,
        segmentIndex: Int64
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Upload.Reply.AppendHeaders, X.ChatMediaUploadAppendResponse> {
        try await self.contract.chat.media.upload.append(
            id: self.id,
            XContracts1.Chat.Media.Upload.Request.Append(media: media, conversationId: conversationId, mediaHashKey: mediaHashKey, segmentIndex: segmentIndex)
        )
    }

    public func finalizeReply(
        conversationId: String,
        mediaHashKey: String,
        numParts: String,
        messageId: String? = nil,
        ttlMsec: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Upload.Reply.FinalizeHeaders, X.ChatMediaUploadFinalizeResponse> {
        try await self.contract.chat.media.upload.finalize(
            id: self.id,
            XContracts1.Chat.Media.Upload.Request.Finalize(conversationId: conversationId, mediaHashKey: mediaHashKey, numParts: numParts, messageId: messageId, ttlMsec: ttlMsec)
        )
    }
}
