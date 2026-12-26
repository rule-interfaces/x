public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Item {
    public struct RetweetedBy: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Tweets.Item {
    public var retweetedBy: X.Path.Tweets.Item.RetweetedBy { .init(contract: contract, id: id) }
}

extension X.Path.Tweets.Item.RetweetedBy {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsRepostedByResponse {
        try await self.contract.tweets.retweetedBy.get(
            id: self.id,
            XContracts3.Tweets.RetweetedBy.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Tweets.RetweetedBy.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.RetweetedBy.Reply.GetHeaders, X.GetPostsRepostedByResponse> {
        try await self.contract.tweets.retweetedBy.get(
            id: self.id,
            XContracts3.Tweets.RetweetedBy.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
