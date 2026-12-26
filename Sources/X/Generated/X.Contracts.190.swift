public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct By: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var by: X.Path.Users.By { .init(contract: contract) }
}

extension X.Path.Users.By {
    public func get(
        usernames: X.Joined<String>,
        userFields: X.Joined<XContracts3.Users.By.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.By.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.By.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersByUsernamesResponse {
        try await self.contract.users.by.get(XContracts3.Users.By.Request.GetQuery(usernames: usernames, userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func getReply(
        usernames: X.Joined<String>,
        userFields: X.Joined<XContracts3.Users.By.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.By.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.By.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.By.Reply.GetHeaders, X.GetUsersByUsernamesResponse> {
        try await self.contract.users.by.get(XContracts3.Users.By.Request.GetQuery(usernames: usernames, userFields: userFields, expansions: expansions, postFields: postFields))
    }
}
