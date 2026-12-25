public import Form
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct DmEvents: Sendable {
        let contract: X.API
        public func get(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            eventTypes: X.Joined<X.API.DmEvents.Request.GetQueryQuery.EventTypes>? = nil,
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.MediaFields>? = nil
        ) async throws(X.Failure) -> X.GetDirectMessagesEventsResponse {
            try await self.contract.dmEvents.get(
                X.API.DmEvents.Request.GetQueryQuery(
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
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            eventTypes: X.Joined<X.API.DmEvents.Request.GetQueryQuery.EventTypes>? = nil,
            dmEventFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.DmEventFields>? = nil,
            expansions: X.Joined<String>? = nil,
            userFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.UserFields>? = nil,
            postFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.PostFields>? = nil,
            mediaFields: X.Joined<X.API.DmEvents.Request.GetQueryQuery.MediaFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmEvents.Reply.GetQueryHeaders, X.GetDirectMessagesEventsResponse> {
            try await self.contract.dmEvents.get(
                X.API.DmEvents.Request.GetQueryQuery(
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
}
