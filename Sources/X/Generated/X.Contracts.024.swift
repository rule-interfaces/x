public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Chat {
    public struct Moderators: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Broadcasts.Chat {
    public var moderators: X.Path.Broadcasts.Chat.Moderators { .init(contract: contract) }
}

extension X.Path.Broadcasts.Chat.Moderators {
    public func get(
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetChatModeratorsResponse {
        try await self.contract.broadcasts.chat.moderators.get(XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func create(userId: String) async throws(X.Failure) -> X.AddChatModeratorResponse {
        try await self.contract.broadcasts.chat.moderators.create(XContracts1.Broadcasts.Chat.Moderators.Request.Create(userId: userId)).body
    }

    public func getReply(
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.GetHeaders, X.GetChatModeratorsResponse> {
        try await self.contract.broadcasts.chat.moderators.get(XContracts1.Broadcasts.Chat.Moderators.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
    }

    public func createReply(userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.CreateHeaders, X.AddChatModeratorResponse> {
        try await self.contract.broadcasts.chat.moderators.create(XContracts1.Broadcasts.Chat.Moderators.Request.Create(userId: userId))
    }
}
