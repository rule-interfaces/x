public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Sources: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var sources: X.Path.Sources { .init(contract: contract) }
}

extension X.Path.Sources {
    public func get() async throws(X.Failure) -> X.ListSourcesResponse { try await self.contract.sources.get().body }

    public func create(name: String, region: String) async throws(X.Failure) -> X.CreateSourceResponse {
        try await self.contract.sources.create(XContracts2.Sources.Request.Create(name: name, region: region)).body
    }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.Reply.GetHeaders, X.ListSourcesResponse> { try await self.contract.sources.get() }

    public func createReply(name: String, region: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.Reply.CreateHeaders, X.CreateSourceResponse> {
        try await self.contract.sources.create(XContracts2.Sources.Request.Create(name: name, region: region))
    }
}
