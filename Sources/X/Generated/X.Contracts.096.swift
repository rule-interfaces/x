public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct DmEvents: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var dmEvents: X.Path.DmEvents { .init(contract: contract) }
}

extension X.Path.DmEvents {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        eventTypes: X.Joined<XContracts2.DmEvents.Request.GetQuery.EventTypes>? = nil,
        dmEventFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> X.GetDirectMessagesEventsResponse {
        try await self.contract.dmEvents.get(
            XContracts2.DmEvents.Request.GetQuery(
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
        eventTypes: X.Joined<XContracts2.DmEvents.Request.GetQuery.EventTypes>? = nil,
        dmEventFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.DmEventFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.UserFields>? = nil,
        postFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.PostFields>? = nil,
        mediaFields: X.Joined<XContracts2.DmEvents.Request.GetQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmEvents.Reply.GetQueryHeaders, X.GetDirectMessagesEventsResponse> {
        try await self.contract.dmEvents.get(
            XContracts2.DmEvents.Request.GetQuery(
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
