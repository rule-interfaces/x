public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Lists.Item {
    public struct Members: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Lists.Item {
    public var members: X.Path.Lists.Item.Members { .init(contract: contract, id: id) }
}

extension X.Path.Lists.Item.Members {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Lists.Members.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Lists.Members.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Lists.Members.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetListsMembersResponse {
        try await self.contract.lists.members.get(
            id: self.id,
            XContracts2.Lists.Members.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func create(userId: String) async throws(X.Failure) -> X.AddListsMemberResponse {
        try await self.contract.lists.members.create(id: self.id, XContracts2.Lists.Members.Request.Create(userId: userId)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts2.Lists.Members.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts2.Lists.Members.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts2.Lists.Members.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Members.Reply.GetHeaders, X.GetListsMembersResponse> {
        try await self.contract.lists.members.get(
            id: self.id,
            XContracts2.Lists.Members.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }

    public func createReply(userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Members.Reply.CreateHeaders, X.AddListsMemberResponse> {
        try await self.contract.lists.members.create(id: self.id, XContracts2.Lists.Members.Request.Create(userId: userId))
    }
}
