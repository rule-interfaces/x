public import Byte
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat {
    public struct MediaHashKey: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let mediaHashKey: String
    }
}

extension X.Path.Chat {
    public func mediaHashKey(_ id: String, _ mediaHashKey: String) -> X.Path.Chat.MediaHashKey { .init(contract: contract, id: id, mediaHashKey: mediaHashKey) }
}

extension X.Path.Chat.MediaHashKey {
    public func get() async throws(X.Failure) -> [Byte] { try await self.contract.chat.media.get(id: self.id, mediaHashKey: self.mediaHashKey).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Media.Reply.GetHeaders, [Byte]> {
        try await self.contract.chat.media.get(id: self.id, mediaHashKey: self.mediaHashKey)
    }
}
