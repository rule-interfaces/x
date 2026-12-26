public import HTTP
public import HTTP_Router_Reply
public import JSON
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct OpenapiJson: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var openapiJson: X.Path.OpenapiJson { .init(contract: contract) }
}

extension X.Path.OpenapiJson {
    public func get() async throws(X.Failure) -> JSON { try await self.contract.openapiJson.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.OpenapiJson.Reply.GetHeaders, JSON> { try await self.contract.openapiJson.get() }
}
