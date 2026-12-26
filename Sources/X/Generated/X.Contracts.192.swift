public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.By.Username {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let username: String
    }
}

extension X.Path.Users.By.Username {
    public func callAsFunction(_ username: String) -> X.Path.Users.By.Username.Item { .init(contract: contract, username: username) }
}

extension X.Path.Users.By.Username.Item {
    public func get(
        userFields: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersByUsernameResponse {
        try await self.contract.users.by.username.get(
            username: self.username,
            XContracts3.Users.By.Username.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        userFields: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.By.Username.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.By.Username.Reply.GetHeaders, X.GetUsersByUsernameResponse> {
        try await self.contract.users.by.username.get(username: self.username, XContracts3.Users.By.Username.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
    }
}
