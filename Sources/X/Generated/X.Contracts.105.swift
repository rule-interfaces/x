public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Lists.Item {
    public struct Followers: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Lists.Item {
    public var followers: X.Path.Lists.Item.Followers { .init(contract: contract, id: id) }
}

extension X.Path.Lists.Item.Followers {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetListsFollowersResponse {
        try await self.contract.lists.followers.get(
            id: self.id,
            XContracts2.Lists.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Lists.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Followers.Reply.GetHeaders, X.GetListsFollowersResponse> {
        try await self.contract.lists.followers.get(
            id: self.id,
            XContracts2.Lists.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
