public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Dm {
    public struct Unblock: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item.Dm {
    public var unblock: X.Path.Users.Item.Dm.Unblock { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Dm.Unblock {
    public func create() async throws(X.Failure) -> X.UnblockUsersDmsResponse { try await self.contract.users.dm.unblock.create(id: self.id).body }

    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Dm.Unblock.Reply.CreateHeaders, X.UnblockUsersDmsResponse> {
        try await self.contract.users.dm.unblock.create(id: self.id)
    }
}
