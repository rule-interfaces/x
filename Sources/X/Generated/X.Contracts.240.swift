public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct DmConversation: Sendable {
        package let contract: XContracts.API
        package let dmConversationId: String
    }
}

extension X.Path {
    public func dmConversation(_ dmConversationId: String) -> X.Path.DmConversation { .init(contract: contract, dmConversationId: dmConversationId) }
}

extension X.Path.DmConversation {
    public func messages(attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil, text: String? = nil) async throws(X.Failure) -> X.CreateDirectMessagesByConversationIdResponse {
        try await self.contract.dmConversations.messages(dmConversationId: self.dmConversationId, XContracts2.DmConversations.Request.Messages(attachments: attachments, text: text)).body
    }

    public func messagesReply(
        attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil,
        text: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.Reply.MessagesHeaders, X.CreateDirectMessagesByConversationIdResponse> {
        try await self.contract.dmConversations.messages(dmConversationId: self.dmConversationId, XContracts2.DmConversations.Request.Messages(attachments: attachments, text: text))
    }
}
