public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Region: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var region: X.Path.Region { .init(contract: contract) }
}

extension X.Path.Region {
    public func get() async throws(X.Failure) -> X.GetRegionResponse { try await self.contract.region.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Region.Reply.GetHeaders, X.GetRegionResponse> { try await self.contract.region.get() }
}
