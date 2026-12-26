public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Dm {
    public struct Block: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item.Dm {
    public var block: X.Path.Users.Item.Dm.Block { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Dm.Block {
    public func create() async throws(X.Failure) -> X.BlockUsersDmsResponse { try await self.contract.users.dm.block.create(id: self.id).body }

    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Dm.Block.Reply.CreateHeaders, X.BlockUsersDmsResponse> {
        try await self.contract.users.dm.block.create(id: self.id)
    }
}
