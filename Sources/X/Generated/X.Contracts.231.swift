public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Tweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var tweets: X.Path.Users.Item.Tweets { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Tweets {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        exclude: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersPostsResponse {
        try await self.contract.users.tweets.get(
            id: self.id,
            XContracts3.Users.Tweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                exclude: exclude,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        exclude: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Tweets.Reply.GetHeaders, X.GetUsersPostsResponse> {
        try await self.contract.users.tweets.get(
            id: self.id,
            XContracts3.Users.Tweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                exclude: exclude,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        )
    }
}
