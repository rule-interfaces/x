public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Spaces.Item {
    public struct Buyers: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Spaces.Item {
    public var buyers: X.Path.Spaces.Item.Buyers { .init(contract: contract, id: id) }
}

extension X.Path.Spaces.Item.Buyers {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetSpacesBuyersResponse {
        try await self.contract.spaces.buyers.get(
            id: self.id,
            XContracts2.Spaces.Buyers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Spaces.Buyers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Buyers.Reply.GetHeaders, X.GetSpacesBuyersResponse> {
        try await self.contract.spaces.buyers.get(
            id: self.id,
            XContracts2.Spaces.Buyers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
