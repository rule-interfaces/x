public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts {
    public struct Categories: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Broadcasts {
    public var categories: X.Path.Broadcasts.Categories { .init(contract: contract) }
}

extension X.Path.Broadcasts.Categories {
    public func get() async throws(X.Failure) -> X.ListLiveCategoriesResponse { try await self.contract.broadcasts.categories.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Categories.Reply.GetHeaders, X.ListLiveCategoriesResponse> {
        try await self.contract.broadcasts.categories.get()
    }
}
