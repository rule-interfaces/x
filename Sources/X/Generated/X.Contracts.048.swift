public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Group {
    public struct Initialize: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat.Conversations.Group {
    public var initialize: X.Path.Chat.Conversations.Group.Initialize { .init(contract: contract) }
}

extension X.Path.Chat.Conversations.Group.Initialize {
    public func create() async throws(X.Failure) -> X.InitializeChatGroupResponse { try await self.contract.chat.conversations.group.initialize.create().body }

    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Group.Initialize.Reply.CreateHeaders, X.InitializeChatGroupResponse> {
        try await self.contract.chat.conversations.group.initialize.create()
    }
}
