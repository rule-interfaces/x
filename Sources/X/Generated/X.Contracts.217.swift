public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct DmConversation: Sendable {
        let contract: X.API
        let dmConversationId: String
        public func messages(attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil, text: String? = nil) async throws(X.Failure) -> X.CreateDirectMessagesByConversationIdResponse {
            try await self.contract.dmConversations.messages(dmConversationId: self.dmConversationId, X.API.DmConversations.Request.Messages(attachments: attachments, text: text)).body
        }
        public func messagesReply(
            attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil,
            text: String? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.Reply.MessagesHeaders, X.CreateDirectMessagesByConversationIdResponse> {
            try await self.contract.dmConversations.messages(dmConversationId: self.dmConversationId, X.API.DmConversations.Request.Messages(attachments: attachments, text: text))
        }
    }
}
