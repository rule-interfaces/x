public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Broadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scheduled: Scheduled.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Broadcasts.Scheduled.Request.GetQueryQuery) async throws(X.Failure) -> X.ListScheduledBroadcastsResponse
            func create(_ request: X.API.Broadcasts.Scheduled.Request.Create) async throws(X.Failure) -> X.CreateScheduledBroadcastResponse
            func get(id: String) async throws(X.Failure) -> X.GetScheduledBroadcastResponse
            func replace(id: String, _ request: X.API.Broadcasts.Scheduled.Request.Replace) async throws(X.Failure) -> X.UpdateScheduledBroadcastResponse
            func delete(id: String, _ query: X.API.Broadcasts.Scheduled.Request.DeleteQuery) async throws(X.Failure) -> X.DeleteScheduledBroadcastResponse
            func live(id: String) async throws(X.Failure) -> X.GoLiveScheduledBroadcastResponse
        }
    }
}

extension X.API.Broadcasts.Scheduled: HTTP.Interface {}

extension X.API.Broadcasts.Scheduled.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/scheduled"
        HTTP.Query.form(X.API.Broadcasts.Scheduled.Request.GetQueryQuery.self)
    }
}

extension X.API.Broadcasts.Scheduled.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/scheduled"
        HTTP.Body.json(X.API.Broadcasts.Scheduled.Request.Create.self)
    }
}

extension X.API.Broadcasts.Scheduled.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/scheduled"
        \.id
    }
}

extension X.API.Broadcasts.Scheduled.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts/scheduled"
        \.id
        HTTP.Body.json(X.API.Broadcasts.Scheduled.Request.Replace.self)
    }
}

extension X.API.Broadcasts.Scheduled.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts/scheduled"
        \.id
        HTTP.Query.form(X.API.Broadcasts.Scheduled.Request.DeleteQuery.self)
    }
}

extension X.API.Broadcasts.Scheduled.Live: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/scheduled"
        \.id
        "live"
    }
}

extension X.API.Broadcasts.Scheduled {
    public enum Request {}
}

extension X.API.Broadcasts.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var oldestStartTime: String?
        public var newestStartTime: String?
        public var paginationToken: String?

        public init(maxResults: Int64? = nil, oldestStartTime: String? = nil, newestStartTime: String? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.oldestStartTime = oldestStartTime
            self.newestStartTime = newestStartTime
            self.paginationToken = paginationToken
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scheduledStartMs: String
        public var sourceId: String
        public var availableForReplay: Bool?
        public var chatOption: String?
        public var description: String?
        public var isLocked: Bool?
        public var liveCategoryId: String?
        public var locale: String?
        public var manualPublish: Bool?
        public var recurrence: X.CreateScheduledBroadcastRecurrence?
        public var scheduledEndMs: String?
        public var telecastId: String?
        public var thumbnailMediaId: String?
        public var title: String?

        public init(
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
        ) {
            self.scheduledStartMs = scheduledStartMs
            self.sourceId = sourceId
            self.availableForReplay = availableForReplay
            self.chatOption = chatOption
            self.description = description
            self.isLocked = isLocked
            self.liveCategoryId = liveCategoryId
            self.locale = locale
            self.manualPublish = manualPublish
            self.recurrence = recurrence
            self.scheduledEndMs = scheduledEndMs
            self.telecastId = telecastId
            self.thumbnailMediaId = thumbnailMediaId
            self.title = title
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var scheduledBroadcastId: String
        public var scheduledEndMs: String
        public var scheduledStartMs: String
        public var availableForReplay: Bool?
        public var chatOption: String?
        public var description: String?
        public var isLocked: Bool?
        public var liveCategoryId: String?
        public var locale: String?
        public var manualPublish: Bool?
        public var rollForward: Bool?
        public var sourceId: String?
        public var thumbnailMediaId: String?
        public var title: String?

        public init(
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
        ) {
            self.scheduledBroadcastId = scheduledBroadcastId
            self.scheduledEndMs = scheduledEndMs
            self.scheduledStartMs = scheduledStartMs
            self.availableForReplay = availableForReplay
            self.chatOption = chatOption
            self.description = description
            self.isLocked = isLocked
            self.liveCategoryId = liveCategoryId
            self.locale = locale
            self.manualPublish = manualPublish
            self.rollForward = rollForward
            self.sourceId = sourceId
            self.thumbnailMediaId = thumbnailMediaId
            self.title = title
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var rollForward: Bool?

        public init(rollForward: Bool? = nil) {
            self.rollForward = rollForward
        }
    }
}
