public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.DmConversations {
    public struct Participant: Sendable {
        package let contract: XContracts.API
        package let participantId: String
    }
}

extension X.Path.DmConversations {
    public func participant(_ participantId: String) -> X.Path.DmConversations.Participant { .init(contract: contract, participantId: participantId) }
}

extension X.Path.DmConversations.Participant {
    public func messages(attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil, text: String? = nil) async throws(X.Failure) -> X.CreateDirectMessagesByParticipantIdResponse {
        try await self.contract.dmConversations.with.messages(participantId: self.participantId, XContracts2.DmConversations.With.Request.Messages(attachments: attachments, text: text)).body
    }

    public func messagesReply(
        attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil,
        text: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.With.Reply.MessagesHeaders, X.CreateDirectMessagesByParticipantIdResponse> {
        try await self.contract.dmConversations.with.messages(participantId: self.participantId, XContracts2.DmConversations.With.Request.Messages(attachments: attachments, text: text))
    }
}
