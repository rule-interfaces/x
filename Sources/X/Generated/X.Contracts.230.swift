public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Timelines {
    public struct ReverseChronological: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item.Timelines {
    public var reverseChronological: X.Path.Users.Item.Timelines.ReverseChronological { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Timelines.ReverseChronological {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        exclude: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersTimelineResponse {
        try await self.contract.users.timelines.reverseChronological.get(
            id: self.id,
            XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery(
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
        exclude: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Timelines.ReverseChronological.Reply.GetHeaders, X.GetUsersTimelineResponse> {
        try await self.contract.users.timelines.reverseChronological.get(
            id: self.id,
            XContracts3.Users.Timelines.ReverseChronological.Request.GetQuery(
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
