public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct DmConversations: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var dmConversations: X.Path.DmConversations { .init(contract: contract) }
}

extension X.Path.DmConversations {
    public func create(message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) async throws(X.Failure) -> X.CreateDirectMessagesConversationResponse {
        try await self.contract.dmConversations.create(XContracts2.DmConversations.Request.Create(message: message, participantIds: participantIds)).body
    }

    public func createReply(
        message: X.CreateDirectMessagesConversationMessage,
        participantIds: [String]
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.Reply.CreateHeaders, X.CreateDirectMessagesConversationResponse> {
        try await self.contract.dmConversations.create(XContracts2.DmConversations.Request.Create(message: message, participantIds: participantIds))
    }
}
