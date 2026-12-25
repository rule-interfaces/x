extension X.Path {
    public struct DmConversation: Sendable {
        let contract: X.API
        let dmConversationId: String
        public func messages(attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil, text: String? = nil) async throws(X.Failure) -> X.CreateDirectMessagesByConversationIdResponse {
            try await self.contract.dmConversations.messages(dmConversationId: self.dmConversationId, X.API.DmConversations.Request.Messages(attachments: attachments, text: text))
        }
    }
}
