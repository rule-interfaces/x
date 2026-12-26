public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Lists: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var lists: X.Path.Lists { .init(contract: contract) }
}

extension X.Path.Lists {
    public func create(_ headers: XContracts2.Lists.Request.CreateHeaders, _ request: XContracts2.Lists.Request.Create) async throws(X.Failure) -> X.CreateListsResponse {
        try await self.contract.lists.create(headers, request).body
    }

    public func createReply(
        _ headers: XContracts2.Lists.Request.CreateHeaders,
        _ request: XContracts2.Lists.Request.Create
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Reply.CreateHeaders, X.CreateListsResponse> {
        try await self.contract.lists.create(headers, request)
    }
}
