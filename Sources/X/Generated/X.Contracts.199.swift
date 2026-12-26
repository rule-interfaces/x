public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct PublicKeys: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var publicKeys: X.Path.Users.PublicKeys { .init(contract: contract) }
}

extension X.Path.Users.PublicKeys {
    public func get(ids: X.Joined<String>, publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetQuery.PublicKeyFields>? = nil) async throws(X.Failure) -> X.GetUsersPublicKeysResponse {
        try await self.contract.users.publicKeys.get(XContracts3.Users.PublicKeys.Request.GetQuery(ids: ids, publicKeyFields: publicKeyFields)).body
    }

    public func getReply(
        ids: X.Joined<String>,
        publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetQuery.PublicKeyFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.GetQueryHeaders, X.GetUsersPublicKeysResponse> {
        try await self.contract.users.publicKeys.get(XContracts3.Users.PublicKeys.Request.GetQuery(ids: ids, publicKeyFields: publicKeyFields))
    }
}
