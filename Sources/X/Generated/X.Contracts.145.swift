public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Spaces {
    public struct Search: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Spaces {
    public var search: X.Path.Spaces.Search { .init(contract: contract) }
}

extension X.Path.Spaces.Search {
    public func get(
        query: String,
        state: XContracts2.Spaces.Search.Request.GetQuery.State? = nil,
        maxResults: Int32? = nil,
        spaceFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> X.SearchSpacesResponse {
        try await self.contract.spaces.search.get(
            XContracts2.Spaces.Search.Request.GetQuery(
                query: query,
                state: state,
                maxResults: maxResults,
                spaceFields: spaceFields,
                expansions: expansions,
                userFields: userFields,
                topicFields: topicFields
            )
        ).body
    }

    public func getReply(
        query: String,
        state: XContracts2.Spaces.Search.Request.GetQuery.State? = nil,
        maxResults: Int32? = nil,
        spaceFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Search.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Search.Reply.GetHeaders, X.SearchSpacesResponse> {
        try await self.contract.spaces.search.get(
            XContracts2.Spaces.Search.Request.GetQuery(
                query: query,
                state: state,
                maxResults: maxResults,
                spaceFields: spaceFields,
                expansions: expansions,
                userFields: userFields,
                topicFields: topicFields
            )
        )
    }
}
