public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Sources: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var sources: X.Path.Users.Item.Sources { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Sources {
    public func get() async throws(X.Failure) -> X.ListUserSourcesResponse { try await self.contract.users.sources.get(id: self.id).body }

    public func create(name: String, region: String? = nil) async throws(X.Failure) -> X.CreateUserSourceResponse {
        try await self.contract.users.sources.create(id: self.id, XContracts3.Users.Sources.Request.Create(name: name, region: region)).body
    }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Sources.Reply.GetIdHeaders, X.ListUserSourcesResponse> {
        try await self.contract.users.sources.get(id: self.id)
    }

    public func createReply(name: String, region: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Sources.Reply.CreateHeaders, X.CreateUserSourceResponse> {
        try await self.contract.users.sources.create(id: self.id, XContracts3.Users.Sources.Request.Create(name: name, region: region))
    }
}
