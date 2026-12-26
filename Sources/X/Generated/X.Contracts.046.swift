public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat {
    public struct Conversations: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat {
    public var conversations: X.Path.Chat.Conversations { .init(contract: contract) }
}

extension X.Path.Chat.Conversations {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        unreadOnly: Bool? = nil,
        type: XContracts1.Chat.Conversations.Request.GetQuery.TypeValue? = nil,
        isArchived: Bool? = nil,
        isMuted: Bool? = nil,
        participantIds: X.Joined<String>? = nil,
        participantQuery: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.ChatConversationFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetChatConversationsResponse {
        try await self.contract.chat.conversations.get(
            XContracts1.Chat.Conversations.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                unreadOnly: unreadOnly,
                type: type,
                isArchived: isArchived,
                isMuted: isMuted,
                participantIds: participantIds,
                participantQuery: participantQuery,
                startTime: startTime,
                endTime: endTime,
                chatConversationFields: chatConversationFields,
                expansions: expansions,
                userFields: userFields
            )
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        unreadOnly: Bool? = nil,
        type: XContracts1.Chat.Conversations.Request.GetQuery.TypeValue? = nil,
        isArchived: Bool? = nil,
        isMuted: Bool? = nil,
        participantIds: X.Joined<String>? = nil,
        participantQuery: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.ChatConversationFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.GetQueryHeaders, X.GetChatConversationsResponse> {
        try await self.contract.chat.conversations.get(
            XContracts1.Chat.Conversations.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                unreadOnly: unreadOnly,
                type: type,
                isArchived: isArchived,
                isMuted: isMuted,
                participantIds: participantIds,
                participantQuery: participantQuery,
                startTime: startTime,
                endTime: endTime,
                chatConversationFields: chatConversationFields,
                expansions: expansions,
                userFields: userFields
            )
        )
    }
}
