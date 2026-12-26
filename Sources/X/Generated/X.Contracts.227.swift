public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Retweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var retweets: X.Path.Users.Item.Retweets { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Retweets {
    public func create(_ headers: XContracts3.Users.Retweets.Request.CreateHeaders, _ request: XContracts3.Users.Retweets.Request.Create) async throws(X.Failure) -> X.RepostPostResponse {
        try await self.contract.users.retweets.create(id: self.id, headers, request).body
    }

    public func createReply(
        _ headers: XContracts3.Users.Retweets.Request.CreateHeaders,
        _ request: XContracts3.Users.Retweets.Request.Create
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Retweets.Reply.CreateHeaders, X.RepostPostResponse> {
        try await self.contract.users.retweets.create(id: self.id, headers, request)
    }
}
