public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Affiliates: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var affiliates: X.Path.Users.Item.Affiliates { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Affiliates {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersAffiliatesResponse {
        try await self.contract.users.affiliates.get(
            id: self.id,
            XContracts3.Users.Affiliates.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Affiliates.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Affiliates.Reply.GetHeaders, X.GetUsersAffiliatesResponse> {
        try await self.contract.users.affiliates.get(
            id: self.id,
            XContracts3.Users.Affiliates.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
