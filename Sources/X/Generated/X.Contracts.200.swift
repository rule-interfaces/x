public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct RepostsOfMe: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var repostsOfMe: X.Path.Users.RepostsOfMe { .init(contract: contract) }
}

extension X.Path.Users.RepostsOfMe {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersRepostsOfMeResponse {
        try await self.contract.users.repostsOfMe.get(
            XContracts3.Users.RepostsOfMe.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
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
        postFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.RepostsOfMe.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.RepostsOfMe.Reply.GetHeaders, X.GetUsersRepostsOfMeResponse> {
        try await self.contract.users.repostsOfMe.get(
            XContracts3.Users.RepostsOfMe.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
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
