public import Byte
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.DmConversations {
    public struct Resource: Sendable {
        package let contract: XContracts.API
        package let dmId: String
        package let mediaId: String
        package let resourceId: String
    }
}

extension X.Path.DmConversations {
    public func resource(_ dmId: String, _ mediaId: String, _ resourceId: String) -> X.Path.DmConversations.Resource {
        .init(contract: contract, dmId: dmId, mediaId: mediaId, resourceId: resourceId)
    }
}

extension X.Path.DmConversations.Resource {
    public func get() async throws(X.Failure) -> [Byte] { try await self.contract.dmConversations.media.get(dmId: self.dmId, mediaId: self.mediaId, resourceId: self.resourceId).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.Media.Reply.GetHeaders, [Byte]> {
        try await self.contract.dmConversations.media.get(dmId: self.dmId, mediaId: self.mediaId, resourceId: self.resourceId)
    }
}
