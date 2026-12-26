public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct User: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let userId: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public func user(_ userId: String) -> X.Path.Chat.Conversations.Item.User { .init(contract: contract, id: id, userId: userId) }
}

extension X.Path.Chat.Conversations.Item.User {
    public func approve(actionSignatures: [X.ApproveChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.ApproveChatGroupAdminRequestResponse {
        try await self.contract.chat.conversations.adminRequests.approve(
            id: self.id,
            userId: self.userId,
            XContracts1.Chat.Conversations.AdminRequests.Request.Approve(actionSignatures: actionSignatures)
        ).body
    }

    public func reject(actionSignatures: [X.RejectChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.RejectChatGroupAdminRequestResponse {
        try await self.contract.chat.conversations.adminRequests.reject(
            id: self.id,
            userId: self.userId,
            XContracts1.Chat.Conversations.AdminRequests.Request.Reject(actionSignatures: actionSignatures)
        ).body
    }

    public func approveReply(
        actionSignatures: [X.ApproveChatGroupAdminRequestActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminRequests.Reply.ApproveHeaders, X.ApproveChatGroupAdminRequestResponse> {
        try await self.contract.chat.conversations.adminRequests.approve(
            id: self.id,
            userId: self.userId,
            XContracts1.Chat.Conversations.AdminRequests.Request.Approve(actionSignatures: actionSignatures)
        )
    }

    public func rejectReply(
        actionSignatures: [X.RejectChatGroupAdminRequestActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminRequests.Reply.RejectHeaders, X.RejectChatGroupAdminRequestResponse> {
        try await self.contract.chat.conversations.adminRequests.reject(
            id: self.id,
            userId: self.userId,
            XContracts1.Chat.Conversations.AdminRequests.Request.Reject(actionSignatures: actionSignatures)
        )
    }
}
