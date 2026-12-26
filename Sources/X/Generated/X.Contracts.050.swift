public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct AdminRequests: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var adminRequests: X.Path.Chat.Conversations.Item.AdminRequests { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.AdminRequests {
    public func get(
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetChatGroupAdminRequestsResponse {
        try await self.contract.chat.conversations.adminRequests.get(
            id: self.id,
            XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery(paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func create(actionSignatures: [X.CreateChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.CreateChatGroupAdminRequestResponse {
        try await self.contract.chat.conversations.adminRequests.create(id: self.id, XContracts1.Chat.Conversations.AdminRequests.Request.Create(actionSignatures: actionSignatures)).body
    }

    public func getReply(
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminRequests.Reply.GetHeaders, X.GetChatGroupAdminRequestsResponse> {
        try await self.contract.chat.conversations.adminRequests.get(
            id: self.id,
            XContracts1.Chat.Conversations.AdminRequests.Request.GetQuery(paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }

    public func createReply(
        actionSignatures: [X.CreateChatGroupAdminRequestActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminRequests.Reply.CreateHeaders, X.CreateChatGroupAdminRequestResponse> {
        try await self.contract.chat.conversations.adminRequests.create(id: self.id, XContracts1.Chat.Conversations.AdminRequests.Request.Create(actionSignatures: actionSignatures))
    }
}
