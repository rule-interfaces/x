public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Account: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var account: X.Path.Account { .init(contract: contract) }
}

extension X.Path.Account {
    public func get() async throws(X.Failure) -> X.GetDeveloperAccountResponse { try await self.contract.account.get().body }

    public func create(metadata: String? = nil) async throws(X.Failure) -> X.EnsureAccountResponse {
        try await self.contract.account.create(XContracts1.Account.Request.Create(metadata: metadata)).body
    }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Account.Reply.GetHeaders, X.GetDeveloperAccountResponse> { try await self.contract.account.get() }

    public func createReply(metadata: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Account.Reply.CreateHeaders, X.EnsureAccountResponse> {
        try await self.contract.account.create(XContracts1.Account.Request.Create(metadata: metadata))
    }
}
