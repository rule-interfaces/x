public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Messages: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var messages: X.Path.Chat.Conversations.Item.Messages { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Messages {
    public func send(
        messageId: String,
        content: X.SendChatMessageContent? = nil,
        conversationToken: String? = nil,
        encodedMessageCreateEvent: String? = nil,
        encodedMessageEventSignature: String? = nil,
        xdkVersion: String? = nil
    ) async throws(X.Failure) -> X.SendChatMessageResponse {
        try await self.contract.chat.conversations.messages.send(
            id: self.id,
            XContracts1.Chat.Conversations.Messages.Request.Send(
                messageId: messageId,
                content: content,
                conversationToken: conversationToken,
                encodedMessageCreateEvent: encodedMessageCreateEvent,
                encodedMessageEventSignature: encodedMessageEventSignature,
                xdkVersion: xdkVersion
            )
        ).body
    }

    public func sendReply(
        messageId: String,
        content: X.SendChatMessageContent? = nil,
        conversationToken: String? = nil,
        encodedMessageCreateEvent: String? = nil,
        encodedMessageEventSignature: String? = nil,
        xdkVersion: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Messages.Reply.SendHeaders, X.SendChatMessageResponse> {
        try await self.contract.chat.conversations.messages.send(
            id: self.id,
            XContracts1.Chat.Conversations.Messages.Request.Send(
                messageId: messageId,
                content: content,
                conversationToken: conversationToken,
                encodedMessageCreateEvent: encodedMessageCreateEvent,
                encodedMessageEventSignature: encodedMessageEventSignature,
                xdkVersion: xdkVersion
            )
        )
    }
}
