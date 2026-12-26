public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Usage {
    public struct Credits: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Usage {
    public var credits: X.Path.Usage.Credits { .init(contract: contract) }
}

extension X.Path.Usage.Credits {
    public func get() async throws(X.Failure) -> X.GetUsageCreditsResponse { try await self.contract.usage.credits.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Usage.Credits.Reply.GetHeaders, X.GetUsageCreditsResponse> { try await self.contract.usage.credits.get() }
}
