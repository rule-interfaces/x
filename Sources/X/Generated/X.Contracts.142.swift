public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Spaces: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var spaces: X.Path.Spaces { .init(contract: contract) }
}

extension X.Path.Spaces {
    public func get(
        ids: X.Joined<String>,
        spaceFields: X.Joined<XContracts2.Spaces.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> X.GetSpacesByIdsResponse {
        try await self.contract.spaces.get(XContracts2.Spaces.Request.GetQuery(ids: ids, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)).body
    }

    public func getReply(
        ids: X.Joined<String>,
        spaceFields: X.Joined<XContracts2.Spaces.Request.GetQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Request.GetQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Request.GetQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Reply.GetQueryHeaders, X.GetSpacesByIdsResponse> {
        try await self.contract.spaces.get(XContracts2.Spaces.Request.GetQuery(ids: ids, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields))
    }
}
