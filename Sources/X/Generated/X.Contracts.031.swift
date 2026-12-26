public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item {
    public struct Chat: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts.Item {
    public var chat: X.Path.Broadcasts.Item.Chat { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Item.Chat {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastChatMessageFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetBroadcastChatResponse {
        try await self.contract.broadcasts.chat.get(
            id: self.id,
            XContracts1.Broadcasts.Chat.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                broadcastChatMessageFields: broadcastChatMessageFields,
                expansions: expansions,
                userFields: userFields
            )
        ).body
    }

    public func create(text: String, relaySource: String? = nil, relayUser: String? = nil, replyTo: String? = nil) async throws(X.Failure) -> X.SendBroadcastChatResponse {
        try await self.contract.broadcasts.chat.create(id: self.id, XContracts1.Broadcasts.Chat.Request.Create(text: text, relaySource: relaySource, relayUser: relayUser, replyTo: replyTo)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastChatMessageFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.GetHeaders, X.GetBroadcastChatResponse> {
        try await self.contract.broadcasts.chat.get(
            id: self.id,
            XContracts1.Broadcasts.Chat.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                broadcastChatMessageFields: broadcastChatMessageFields,
                expansions: expansions,
                userFields: userFields
            )
        )
    }

    public func createReply(
        text: String,
        relaySource: String? = nil,
        relayUser: String? = nil,
        replyTo: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.CreateHeaders, X.SendBroadcastChatResponse> {
        try await self.contract.broadcasts.chat.create(id: self.id, XContracts1.Broadcasts.Chat.Request.Create(text: text, relaySource: relaySource, relayUser: relayUser, replyTo: replyTo))
    }
}
