public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Users: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var users: X.Path.Users { .init(contract: contract) }
}

extension X.Path.Users {
    public func get(
        ids: X.Joined<String>,
        userFields: X.Joined<XContracts3.Users.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersByIdsResponse {
        try await self.contract.users.get(XContracts3.Users.Request.GetQuery(ids: ids, userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func getReply(
        ids: X.Joined<String>,
        userFields: X.Joined<XContracts3.Users.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Reply.GetQueryHeaders, X.GetUsersByIdsResponse> {
        try await self.contract.users.get(XContracts3.Users.Request.GetQuery(ids: ids, userFields: userFields, expansions: expansions, postFields: postFields))
    }
}
