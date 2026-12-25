extension X.Path {
    public struct Communities: Sendable {
        let contract: X.API
        public var search: X.Path.Communities.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Communities.Item { .init(contract: contract, id: id) }

        public struct Search: Sendable {
            let contract: X.API
            public func get(
                query: String,
                maxResults: Int64? = nil,
                nextToken: String? = nil,
                paginationToken: String? = nil,
                communityFields: X.Joined<X.API.Communities.Search.Request.GetQuery.CommunityFields>? = nil
            ) async throws(X.Failure) -> X.SearchCommunitiesResponse {
                try await self.contract.communities.search.get(
                    X.API.Communities.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, paginationToken: paginationToken, communityFields: communityFields)
                )
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public func get(communityFields: X.Joined<X.API.Communities.Request.GetQuery.CommunityFields>? = nil) async throws(X.Failure) -> X.GetCommunitiesByIdResponse {
                try await self.contract.communities.get(id: self.id, X.API.Communities.Request.GetQuery(communityFields: communityFields))
            }
        }
    }
}
