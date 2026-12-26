public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Tweets {
    public func callAsFunction(_ id: String) -> X.Path.Tweets.Item { .init(contract: contract, id: id) }
}

extension X.Path.Tweets.Item {
    public func get(
        postFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsByIdResponse {
        try await self.contract.tweets.get(
            id: self.id,
            XContracts3.Tweets.Request.GetIdQuery(postFields: postFields, expansions: expansions, userFields: userFields, mediaFields: mediaFields, pollFields: pollFields, placeFields: placeFields)
        ).body
    }

    public func delete() async throws(X.Failure) -> X.DeletePostsResponse { try await self.contract.tweets.delete(id: self.id).body }

    public func getReply(
        postFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Request.GetIdQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.GetIdHeaders, X.GetPostsByIdResponse> {
        try await self.contract.tweets.get(
            id: self.id,
            XContracts3.Tweets.Request.GetIdQuery(postFields: postFields, expansions: expansions, userFields: userFields, mediaFields: mediaFields, pollFields: pollFields, placeFields: placeFields)
        )
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.DeleteHeaders, X.DeletePostsResponse> { try await self.contract.tweets.delete(id: self.id) }
}
