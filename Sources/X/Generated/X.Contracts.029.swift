public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Scheduled {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts.Scheduled {
    public func callAsFunction(_ id: String) -> X.Path.Broadcasts.Scheduled.Item { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Scheduled.Item {
    public func get() async throws(X.Failure) -> X.GetScheduledBroadcastResponse { try await self.contract.broadcasts.scheduled.get(id: self.id).body }

    public func replace(
        scheduledBroadcastId: String,
        scheduledEndMs: String,
        scheduledStartMs: String,
        availableForReplay: Bool? = nil,
        chatOption: String? = nil,
        description: String? = nil,
        isLocked: Bool? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        manualPublish: Bool? = nil,
        rollForward: Bool? = nil,
        sourceId: String? = nil,
        thumbnailMediaId: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.UpdateScheduledBroadcastResponse {
        try await self.contract.broadcasts.scheduled.replace(
            id: self.id,
            XContracts1.Broadcasts.Scheduled.Request.Replace(
                scheduledBroadcastId: scheduledBroadcastId,
                scheduledEndMs: scheduledEndMs,
                scheduledStartMs: scheduledStartMs,
                availableForReplay: availableForReplay,
                chatOption: chatOption,
                description: description,
                isLocked: isLocked,
                liveCategoryId: liveCategoryId,
                locale: locale,
                manualPublish: manualPublish,
                rollForward: rollForward,
                sourceId: sourceId,
                thumbnailMediaId: thumbnailMediaId,
                title: title
            )
        ).body
    }

    public func delete(rollForward: Bool? = nil) async throws(X.Failure) -> X.DeleteScheduledBroadcastResponse {
        try await self.contract.broadcasts.scheduled.delete(id: self.id, XContracts1.Broadcasts.Scheduled.Request.DeleteQuery(rollForward: rollForward)).body
    }

    public func live() async throws(X.Failure) -> X.GoLiveScheduledBroadcastResponse { try await self.contract.broadcasts.scheduled.live(id: self.id).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders, X.GetScheduledBroadcastResponse> {
        try await self.contract.broadcasts.scheduled.get(id: self.id)
    }

    public func replaceReply(
        scheduledBroadcastId: String,
        scheduledEndMs: String,
        scheduledStartMs: String,
        availableForReplay: Bool? = nil,
        chatOption: String? = nil,
        description: String? = nil,
        isLocked: Bool? = nil,
        liveCategoryId: String? = nil,
        locale: String? = nil,
        manualPublish: Bool? = nil,
        rollForward: Bool? = nil,
        sourceId: String? = nil,
        thumbnailMediaId: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders, X.UpdateScheduledBroadcastResponse> {
        try await self.contract.broadcasts.scheduled.replace(
            id: self.id,
            XContracts1.Broadcasts.Scheduled.Request.Replace(
                scheduledBroadcastId: scheduledBroadcastId,
                scheduledEndMs: scheduledEndMs,
                scheduledStartMs: scheduledStartMs,
                availableForReplay: availableForReplay,
                chatOption: chatOption,
                description: description,
                isLocked: isLocked,
                liveCategoryId: liveCategoryId,
                locale: locale,
                manualPublish: manualPublish,
                rollForward: rollForward,
                sourceId: sourceId,
                thumbnailMediaId: thumbnailMediaId,
                title: title
            )
        )
    }

    public func deleteReply(rollForward: Bool? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders, X.DeleteScheduledBroadcastResponse> {
        try await self.contract.broadcasts.scheduled.delete(id: self.id, XContracts1.Broadcasts.Scheduled.Request.DeleteQuery(rollForward: rollForward))
    }

    public func liveReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders, X.GoLiveScheduledBroadcastResponse> {
        try await self.contract.broadcasts.scheduled.live(id: self.id)
    }
}
