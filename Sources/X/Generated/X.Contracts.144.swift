public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Spaces.By {
    public struct CreatorIds: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Spaces.By {
    public var creatorIds: X.Path.Spaces.By.CreatorIds { .init(contract: contract) }
}

extension X.Path.Spaces.By.CreatorIds {
    public func get(
        userIds: X.Joined<String>,
        spaceFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> X.GetSpacesByCreatorIdsResponse {
        try await self.contract.spaces.by.creatorIds.get(
            XContracts2.Spaces.By.CreatorIds.Request.GetQuery(userIds: userIds, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)
        ).body
    }

    public func getReply(
        userIds: X.Joined<String>,
        spaceFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.By.CreatorIds.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.By.CreatorIds.Reply.GetHeaders, X.GetSpacesByCreatorIdsResponse> {
        try await self.contract.spaces.by.creatorIds.get(
            XContracts2.Spaces.By.CreatorIds.Request.GetQuery(userIds: userIds, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)
        )
    }
}
