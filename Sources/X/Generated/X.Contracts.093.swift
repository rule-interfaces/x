public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.DmConversations.Participant {
    public struct DmEvents: Sendable {
        package let contract: XContracts.API
        package let participantId: String
    }
}

extension X.Path.DmConversations.Participant {
    public var dmEvents: X.Path.DmConversations.Participant.DmEvents { .init(contract: contract, participantId: participantId) }
}

extension X.Path.DmConversations.Participant.DmEvents {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        eventTypes: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>? = nil,
        dmEventFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> X.GetDirectMessagesEventsByParticipantIdResponse {
        try await self.contract.dmConversations.with.dmEvents.get(
            participantId: self.participantId,
            XContracts2.DmConversations.With.DmEvents.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                eventTypes: eventTypes,
                dmEventFields: dmEventFields,
                expansions: expansions,
                userFields: userFields,
                postFields: postFields,
                mediaFields: mediaFields
            )
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        eventTypes: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>? = nil,
        dmEventFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.With.DmEvents.Reply.GetHeaders, X.GetDirectMessagesEventsByParticipantIdResponse> {
        try await self.contract.dmConversations.with.dmEvents.get(
            participantId: self.participantId,
            XContracts2.DmConversations.With.DmEvents.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                eventTypes: eventTypes,
                dmEventFields: dmEventFields,
                expansions: expansions,
                userFields: userFields,
                postFields: postFields,
                mediaFields: mediaFields
            )
        )
    }
}
