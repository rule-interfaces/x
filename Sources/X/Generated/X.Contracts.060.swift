public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.JoinRequests {
    public struct Reject: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.JoinRequests {
    public var reject: X.Path.Chat.Conversations.Item.JoinRequests.Reject { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.JoinRequests.Reject {
    public func create(userIds: [String], actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]? = nil) async throws(X.Failure) -> X.RejectChatGroupJoinRequestsResponse {
        try await self.contract.chat.conversations.joinRequests.reject.create(
            id: self.id,
            XContracts1.Chat.Conversations.JoinRequests.Reject.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
        ).body
    }

    public func createReply(
        userIds: [String],
        actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.JoinRequests.Reject.Reply.CreateHeaders, X.RejectChatGroupJoinRequestsResponse> {
        try await self.contract.chat.conversations.joinRequests.reject.create(
            id: self.id,
            XContracts1.Chat.Conversations.JoinRequests.Reject.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
        )
    }
}
