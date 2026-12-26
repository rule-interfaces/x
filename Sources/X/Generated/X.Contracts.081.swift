public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Communities {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Communities {
    public func callAsFunction(_ id: String) -> X.Path.Communities.Item { .init(contract: contract, id: id) }
}

extension X.Path.Communities.Item {
    public func get(communityFields: X.Joined<XContracts2.Communities.Request.GetQuery.CommunityFields>? = nil) async throws(X.Failure) -> X.GetCommunitiesByIdResponse {
        try await self.contract.communities.get(id: self.id, XContracts2.Communities.Request.GetQuery(communityFields: communityFields)).body
    }

    public func getReply(
        communityFields: X.Joined<XContracts2.Communities.Request.GetQuery.CommunityFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Communities.Reply.GetHeaders, X.GetCommunitiesByIdResponse> {
        try await self.contract.communities.get(id: self.id, XContracts2.Communities.Request.GetQuery(communityFields: communityFields))
    }
}
