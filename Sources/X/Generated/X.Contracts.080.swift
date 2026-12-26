public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Communities {
    public struct Search: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Communities {
    public var search: X.Path.Communities.Search { .init(contract: contract) }
}

extension X.Path.Communities.Search {
    public func get(
        query: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        communityFields: X.Joined<XContracts2.Communities.Search.Request.GetQuery.CommunityFields>? = nil
    ) async throws(X.Failure) -> X.SearchCommunitiesResponse {
        try await self.contract.communities.search.get(
            XContracts2.Communities.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, paginationToken: paginationToken, communityFields: communityFields)
        ).body
    }

    public func getReply(
        query: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        communityFields: X.Joined<XContracts2.Communities.Search.Request.GetQuery.CommunityFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Communities.Search.Reply.GetHeaders, X.SearchCommunitiesResponse> {
        try await self.contract.communities.search.get(
            XContracts2.Communities.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, paginationToken: paginationToken, communityFields: communityFields)
        )
    }
}
