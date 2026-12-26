public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Mentions: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var mentions: X.Path.Users.Item.Mentions { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Mentions {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        postFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersMentionsResponse {
        try await self.contract.users.mentions.get(
            id: self.id,
            XContracts3.Users.Mentions.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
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
        postFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Mentions.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Mentions.Reply.GetHeaders, X.GetUsersMentionsResponse> {
        try await self.contract.users.mentions.get(
            id: self.id,
            XContracts3.Users.Mentions.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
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
