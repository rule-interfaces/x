public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users {
    public func callAsFunction(_ id: String) -> X.Path.Users.Item { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item {
    public func get(
        userFields: X.Joined<XContracts3.Users.Request.GetIdQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Request.GetIdQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Request.GetIdQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersByIdResponse {
        try await self.contract.users.get(id: self.id, XContracts3.Users.Request.GetIdQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func getReply(
        userFields: X.Joined<XContracts3.Users.Request.GetIdQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Request.GetIdQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Request.GetIdQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Reply.GetIdHeaders, X.GetUsersByIdResponse> {
        try await self.contract.users.get(id: self.id, XContracts3.Users.Request.GetIdQuery(userFields: userFields, expansions: expansions, postFields: postFields))
    }
}
