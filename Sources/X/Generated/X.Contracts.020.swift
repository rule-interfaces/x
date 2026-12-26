public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Bots.Item {
    public struct Token: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Bots.Item {
    public var token: X.Path.Bots.Item.Token { .init(contract: contract, id: id) }
}

extension X.Path.Bots.Item.Token {
    public func create(scopes: [String]? = nil) async throws(X.Failure) -> X.RotateBotTokenResponse {
        try await self.contract.bots.token.create(id: self.id, XContracts1.Bots.Token.Request.Create(scopes: scopes)).body
    }

    public func delete() async throws(X.Failure) -> X.RevokeBotTokenResponse { try await self.contract.bots.token.delete(id: self.id).body }

    public func createReply(scopes: [String]? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Token.Reply.CreateHeaders, X.RotateBotTokenResponse> {
        try await self.contract.bots.token.create(id: self.id, XContracts1.Bots.Token.Request.Create(scopes: scopes))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Token.Reply.DeleteHeaders, X.RevokeBotTokenResponse> {
        try await self.contract.bots.token.delete(id: self.id)
    }
}
