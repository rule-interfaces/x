public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct PublicKeys: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var publicKeys: X.Path.Users.Item.PublicKeys { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.PublicKeys {
    public func get(publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil) async throws(X.Failure) -> X.GetUsersPublicKeyResponse {
        try await self.contract.users.publicKeys.get(id: self.id, XContracts3.Users.PublicKeys.Request.GetIdQuery(publicKeyFields: publicKeyFields)).body
    }

    public func create(publicKey: X.AddUserPublicKeyPublicKey) async throws(X.Failure) -> X.AddUserPublicKeyResponse {
        try await self.contract.users.publicKeys.create(id: self.id, XContracts3.Users.PublicKeys.Request.Create(publicKey: publicKey)).body
    }

    public func getReply(
        publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.GetIdHeaders, X.GetUsersPublicKeyResponse> {
        try await self.contract.users.publicKeys.get(id: self.id, XContracts3.Users.PublicKeys.Request.GetIdQuery(publicKeyFields: publicKeyFields))
    }

    public func createReply(publicKey: X.AddUserPublicKeyPublicKey) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.CreateHeaders, X.AddUserPublicKeyResponse> {
        try await self.contract.users.publicKeys.create(id: self.id, XContracts3.Users.PublicKeys.Request.Create(publicKey: publicKey))
    }
}
