public import Form

extension X.Path {
    public struct Event: Sendable {
        let contract: X.API
        let eventId: String
        public func get(
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.MediaFields>? = nil
        ) async throws(X.Failure) -> X.GetDirectMessagesEventsByIdResponse {
            try await self.contract.dmEvents.get(
                eventId: self.eventId,
                X.API.DmEvents.Request.GetEventIdQuery(dmEventFields: dmEventFields, expansions: expansions, userFields: userFields, postFields: postFields, mediaFields: mediaFields)
            )
        }
        public func delete() async throws(X.Failure) -> X.DeleteDirectMessagesEventsResponse { try await self.contract.dmEvents.delete(eventId: self.eventId) }
    }
}
