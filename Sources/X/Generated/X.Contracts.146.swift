public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Spaces {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Spaces {
    public func callAsFunction(_ id: String) -> X.Path.Spaces.Item { .init(contract: contract, id: id) }
}

extension X.Path.Spaces.Item {
    public func get(
        spaceFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> X.GetSpacesByIdResponse {
        try await self.contract.spaces.get(id: self.id, XContracts2.Spaces.Request.GetIdQuery(spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)).body
    }

    public func getReply(
        spaceFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.UserFields>? = nil,
        topicFields: X.Joined<XContracts2.Spaces.Request.GetIdQuery.TopicFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Reply.GetIdHeaders, X.GetSpacesByIdResponse> {
        try await self.contract.spaces.get(id: self.id, XContracts2.Spaces.Request.GetIdQuery(spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields))
    }
}
