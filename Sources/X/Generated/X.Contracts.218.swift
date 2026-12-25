public import Form
public import HTTP
public import HTTP_Router_Reply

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
            ).body
        }
        public func delete() async throws(X.Failure) -> X.DeleteDirectMessagesEventsResponse { try await self.contract.dmEvents.delete(eventId: self.eventId).body }
        public func getReply(
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetEventIdQuery.MediaFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.GetEventIdHeaders, X.GetDirectMessagesEventsByIdResponse> {
            try await self.contract.dmEvents.get(
                eventId: self.eventId,
                X.API.DmEvents.Request.GetEventIdQuery(dmEventFields: dmEventFields, expansions: expansions, userFields: userFields, postFields: postFields, mediaFields: mediaFields)
            )
        }
        public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.DeleteHeaders, X.DeleteDirectMessagesEventsResponse> {
            try await self.contract.dmEvents.delete(eventId: self.eventId)
        }
    }
}
