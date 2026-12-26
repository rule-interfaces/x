public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Event: Sendable {
        package let contract: XContracts.API
        package let eventId: String
    }
}

extension X.Path {
    public func event(_ eventId: String) -> X.Path.Event { .init(contract: contract, eventId: eventId) }
}

extension X.Path.Event {
    public func get(
        dmEventFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> X.GetDirectMessagesEventsByIdResponse {
        try await self.contract.dmEvents.get(
            eventId: self.eventId,
            XContracts2.DmEvents.Request.GetEventIdQuery(dmEventFields: dmEventFields, expansions: expansions, userFields: userFields, postFields: postFields, mediaFields: mediaFields)
        ).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteDirectMessagesEventsResponse { try await self.contract.dmEvents.delete(eventId: self.eventId).body }

    public func getReply(
        dmEventFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmEvents.Request.GetEventIdQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmEvents.Reply.GetEventIdHeaders, X.GetDirectMessagesEventsByIdResponse> {
        try await self.contract.dmEvents.get(
            eventId: self.eventId,
            XContracts2.DmEvents.Request.GetEventIdQuery(dmEventFields: dmEventFields, expansions: expansions, userFields: userFields, postFields: postFields, mediaFields: mediaFields)
        )
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmEvents.Reply.DeleteHeaders, X.DeleteDirectMessagesEventsResponse> {
        try await self.contract.dmEvents.delete(eventId: self.eventId)
    }
}
