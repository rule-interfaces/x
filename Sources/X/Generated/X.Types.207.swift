public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoLiveScheduledBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var availableForReplay: Bool?
        public var broadcastId: String?
        public var chatOption: String?
        public var description: String?
        public var liveCategoryId: String?
        public var locale: String?
        public var manualPublish: Bool?
        public var recurringScheduleId: String?
        public var scheduledBroadcastId: String?
        public var scheduledEndMs: String?
        public var scheduledStartMs: String?
        public var sourceId: String?
        public var state: String?
        public var telecastId: String?
        public var thumbnailMediaId: String?
        public var title: String?

        public init(
            availableForReplay: Bool? = nil,
            broadcastId: String? = nil,
            chatOption: String? = nil,
            description: String? = nil,
            liveCategoryId: String? = nil,
            locale: String? = nil,
            manualPublish: Bool? = nil,
            recurringScheduleId: String? = nil,
            scheduledBroadcastId: String? = nil,
            scheduledEndMs: String? = nil,
            scheduledStartMs: String? = nil,
            sourceId: String? = nil,
            state: String? = nil,
            telecastId: String? = nil,
            thumbnailMediaId: String? = nil,
            title: String? = nil
        ) {
            self.availableForReplay = availableForReplay
            self.broadcastId = broadcastId
            self.chatOption = chatOption
            self.description = description
            self.liveCategoryId = liveCategoryId
            self.locale = locale
            self.manualPublish = manualPublish
            self.recurringScheduleId = recurringScheduleId
            self.scheduledBroadcastId = scheduledBroadcastId
            self.scheduledEndMs = scheduledEndMs
            self.scheduledStartMs = scheduledStartMs
            self.sourceId = sourceId
            self.state = state
            self.telecastId = telecastId
            self.thumbnailMediaId = thumbnailMediaId
            self.title = title
        }
    }
}
