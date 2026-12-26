public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Calls.Calendar {
    public struct Links: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Calls.Calendar {
    public var links: X.Path.Calls.Calendar.Links { .init(contract: contract) }
}

extension X.Path.Calls.Calendar.Links {
    public func get() async throws(X.Failure) -> X.ListCallCalendarsResponse { try await self.contract.calls.calendar.links.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Calendar.Links.Reply.GetHeaders, X.ListCallCalendarsResponse> {
        try await self.contract.calls.calendar.links.get()
    }
}
