public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct Me: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var me: X.Path.Users.Me { .init(contract: contract) }
}

extension X.Path.Users.Me {
    public func get(
        userFields: X.Joined<XContracts3.Users.Me.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersMeResponse {
        try await self.contract.users.me.get(XContracts3.Users.Me.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func getReply(
        userFields: X.Joined<XContracts3.Users.Me.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Me.Reply.GetHeaders, X.GetUsersMeResponse> {
        try await self.contract.users.me.get(XContracts3.Users.Me.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
    }
}
