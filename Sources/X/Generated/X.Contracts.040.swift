public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Calls.Calendar {
    public struct Link: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Calls.Calendar {
    public var link: X.Path.Calls.Calendar.Link { .init(contract: contract) }
}

extension X.Path.Calls.Calendar.Link {
    public func create(provider: XContracts1.Calls.Calendar.Link.Request.Create.Provider) async throws(X.Failure) -> X.LinkCallCalendarResponse {
        try await self.contract.calls.calendar.link.create(XContracts1.Calls.Calendar.Link.Request.Create(provider: provider)).body
    }

    public func delete(provider: XContracts1.Calls.Calendar.Link.Request.DeleteQuery.Provider, linkId: String? = nil) async throws(X.Failure) -> X.UnlinkCallCalendarResponse {
        try await self.contract.calls.calendar.link.delete(XContracts1.Calls.Calendar.Link.Request.DeleteQuery(provider: provider, linkId: linkId)).body
    }

    public func createReply(
        provider: XContracts1.Calls.Calendar.Link.Request.Create.Provider
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Calendar.Link.Reply.CreateHeaders, X.LinkCallCalendarResponse> {
        try await self.contract.calls.calendar.link.create(XContracts1.Calls.Calendar.Link.Request.Create(provider: provider))
    }

    public func deleteReply(
        provider: XContracts1.Calls.Calendar.Link.Request.DeleteQuery.Provider,
        linkId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Calendar.Link.Reply.DeleteHeaders, X.UnlinkCallCalendarResponse> {
        try await self.contract.calls.calendar.link.delete(XContracts1.Calls.Calendar.Link.Request.DeleteQuery(provider: provider, linkId: linkId))
    }
}
