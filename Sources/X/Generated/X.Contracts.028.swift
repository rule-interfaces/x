public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts {
    public struct Scheduled: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Broadcasts {
    public var scheduled: X.Path.Broadcasts.Scheduled { .init(contract: contract) }
}

extension X.Path.Broadcasts.Scheduled {
    public func get(
        maxResults: Int32? = nil,
        oldestStartTime: String? = nil,
        newestStartTime: String? = nil,
        paginationToken: String? = nil
    ) async throws(X.Failure) -> X.ListScheduledBroadcastsResponse {
        try await self.contract.broadcasts.scheduled.get(
            XContracts1.Broadcasts.Scheduled.Request.GetQuery(maxResults: maxResults, oldestStartTime: oldestStartTime, newestStartTime: newestStartTime, paginationToken: paginationToken)
        ).body
    }

    public func create(
        scheduledStartMs: String,
        sourceId: String,
        availableForReplay: Bool? = nil,
        chatOption: String? = nil,
        description: String? = nil,
        isLocked: Bool? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        manualPublish: Bool? = nil,
        recurrence: X.CreateScheduledBroadcastRecurrence? = nil,
        scheduledEndMs: String? = nil,
        telecastId: String? = nil,
        thumbnailMediaId: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.CreateScheduledBroadcastResponse {
        try await self.contract.broadcasts.scheduled.create(
            XContracts1.Broadcasts.Scheduled.Request.Create(
                scheduledStartMs: scheduledStartMs,
                sourceId: sourceId,
                availableForReplay: availableForReplay,
                chatOption: chatOption,
                description: description,
                isLocked: isLocked,
                liveCategoryId: liveCategoryId,
                locale: locale,
                manualPublish: manualPublish,
                recurrence: recurrence,
                scheduledEndMs: scheduledEndMs,
                telecastId: telecastId,
                thumbnailMediaId: thumbnailMediaId,
                title: title
            )
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        oldestStartTime: String? = nil,
        newestStartTime: String? = nil,
        paginationToken: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders, X.ListScheduledBroadcastsResponse> {
        try await self.contract.broadcasts.scheduled.get(
            XContracts1.Broadcasts.Scheduled.Request.GetQuery(maxResults: maxResults, oldestStartTime: oldestStartTime, newestStartTime: newestStartTime, paginationToken: paginationToken)
        )
    }

    public func createReply(
        scheduledStartMs: String,
        sourceId: String,
        availableForReplay: Bool? = nil,
        chatOption: String? = nil,
        description: String? = nil,
        isLocked: Bool? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        manualPublish: Bool? = nil,
        recurrence: X.CreateScheduledBroadcastRecurrence? = nil,
        scheduledEndMs: String? = nil,
        telecastId: String? = nil,
        thumbnailMediaId: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders, X.CreateScheduledBroadcastResponse> {
        try await self.contract.broadcasts.scheduled.create(
            XContracts1.Broadcasts.Scheduled.Request.Create(
                scheduledStartMs: scheduledStartMs,
                sourceId: sourceId,
                availableForReplay: availableForReplay,
                chatOption: chatOption,
                description: description,
                isLocked: isLocked,
                liveCategoryId: liveCategoryId,
                locale: locale,
                manualPublish: manualPublish,
                recurrence: recurrence,
                scheduledEndMs: scheduledEndMs,
                telecastId: telecastId,
                thumbnailMediaId: thumbnailMediaId,
                title: title
            )
        )
    }
}
