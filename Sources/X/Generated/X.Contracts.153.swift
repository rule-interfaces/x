public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Tweets: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var tweets: X.Path.Tweets { .init(contract: contract) }
}

extension X.Path.Tweets {
    public func get(
        ids: X.Joined<String>,
        postFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsByIdsResponse {
        try await self.contract.tweets.get(
            XContracts3.Tweets.Request.GetQuery(
                ids: ids,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        ).body
    }

    public func create(_ headers: XContracts3.Tweets.Request.CreateHeaders, _ request: XContracts3.Tweets.Request.Create) async throws(X.Failure) -> X.CreatePostsResponse {
        try await self.contract.tweets.create(headers, request).body
    }

    public func getReply(
        ids: X.Joined<String>,
        postFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.GetQueryHeaders, X.GetPostsByIdsResponse> {
        try await self.contract.tweets.get(
            XContracts3.Tweets.Request.GetQuery(
                ids: ids,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        )
    }

    public func createReply(
        _ headers: XContracts3.Tweets.Request.CreateHeaders,
        _ request: XContracts3.Tweets.Request.Create
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Reply.CreateHeaders, X.CreatePostsResponse> {
        try await self.contract.tweets.create(headers, request)
    }
}
