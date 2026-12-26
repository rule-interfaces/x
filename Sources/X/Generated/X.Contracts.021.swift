public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Broadcasts: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var broadcasts: X.Path.Broadcasts { .init(contract: contract) }
}

extension X.Path.Broadcasts {
    public func get(
        ids: X.Joined<String>? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetQuery.BroadcastFields>? = nil
    ) async throws(X.Failure) -> X.ListBroadcastsResponse {
        try await self.contract.broadcasts.get(XContracts1.Broadcasts.Request.GetQuery(ids: ids, maxResults: maxResults, paginationToken: paginationToken, broadcastFields: broadcastFields)).body
    }

    public func create(
        sourceId: String,
        additionalSourceIds: [String]? = nil,
        chatOption: Int64? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        shouldNotTweet: Bool? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.CreateBroadcastResponse {
        try await self.contract.broadcasts.create(
            XContracts1.Broadcasts.Request.Create(
                sourceId: sourceId,
                additionalSourceIds: additionalSourceIds,
                chatOption: chatOption,
                liveCategoryId: liveCategoryId,
                locale: locale,
                shouldNotTweet: shouldNotTweet,
                title: title
            )
        ).body
    }

    public func getReply(
        ids: X.Joined<String>? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetQuery.BroadcastFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.GetQueryHeaders, X.ListBroadcastsResponse> {
        try await self.contract.broadcasts.get(XContracts1.Broadcasts.Request.GetQuery(ids: ids, maxResults: maxResults, paginationToken: paginationToken, broadcastFields: broadcastFields))
    }

    public func createReply(
        sourceId: String,
        additionalSourceIds: [String]? = nil,
        chatOption: Int64? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        shouldNotTweet: Bool? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.CreateHeaders, X.CreateBroadcastResponse> {
        try await self.contract.broadcasts.create(
            XContracts1.Broadcasts.Request.Create(
                sourceId: sourceId,
                additionalSourceIds: additionalSourceIds,
                chatOption: chatOption,
                liveCategoryId: liveCategoryId,
                locale: locale,
                shouldNotTweet: shouldNotTweet,
                title: title
            )
        )
    }
}
