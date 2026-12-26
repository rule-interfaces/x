public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct Search: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var search: X.Path.Users.Search { .init(contract: contract) }
}

extension X.Path.Users.Search {
    public func get(
        query: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Search.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Search.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Search.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.SearchUsersResponse {
        try await self.contract.users.search.get(
            XContracts3.Users.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        query: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Search.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Search.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Search.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Search.Reply.GetHeaders, X.SearchUsersResponse> {
        try await self.contract.users.search.get(
            XContracts3.Users.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
