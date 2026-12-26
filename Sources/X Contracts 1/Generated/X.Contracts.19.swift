import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scheduled: Scheduled.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Broadcasts.Scheduled.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders, X.ListScheduledBroadcastsResponse>
            func create(
                _ request: XContracts1.Broadcasts.Scheduled.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders, X.CreateScheduledBroadcastResponse>
            func get(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders, X.GetScheduledBroadcastResponse>
            func replace(
                id: String,
                _ request: XContracts1.Broadcasts.Scheduled.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders, X.UpdateScheduledBroadcastResponse>
            func delete(
                id: String,
                _ query: XContracts1.Broadcasts.Scheduled.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders, X.DeleteScheduledBroadcastResponse>
            func live(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders, X.GoLiveScheduledBroadcastResponse>
        }
    }
}

extension XContracts1.Broadcasts.Scheduled: HTTP.Interface {}

extension XContracts1.Broadcasts.Scheduled.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/scheduled"
        HTTP.Query.form(XContracts1.Broadcasts.Scheduled.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.ListScheduledBroadcastsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.ListScheduledBroadcastsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/scheduled"
        HTTP.Body.json(XContracts1.Broadcasts.Scheduled.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateScheduledBroadcastResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateScheduledBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts/scheduled"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetScheduledBroadcastResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetScheduledBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts/scheduled"
        \.id
        HTTP.Body.json(XContracts1.Broadcasts.Scheduled.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateScheduledBroadcastResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateScheduledBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts/scheduled"
        \.id
        HTTP.Query.form(XContracts1.Broadcasts.Scheduled.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteScheduledBroadcastResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteScheduledBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled.Live: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts/scheduled"
        \.id
        "live"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders>, HTTP.Reply.JSON<X.GoLiveScheduledBroadcastResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders.self), HTTP.Reply.JSON(X.GoLiveScheduledBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Scheduled {
    public enum Request {}
}

extension XContracts1.Broadcasts.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var oldestStartTime: String?
        public var newestStartTime: String?
        public var paginationToken: String?

        public init(maxResults: Int32? = nil, oldestStartTime: String? = nil, newestStartTime: String? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.oldestStartTime = oldestStartTime
            self.newestStartTime = newestStartTime
            self.paginationToken = paginationToken
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Request {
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
}

extension XContracts1.Broadcasts.Scheduled.Request {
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
}

extension XContracts1.Broadcasts.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var rollForward: Bool?

        public init(rollForward: Bool? = nil) {
            self.rollForward = rollForward
        }
    }
}

extension XContracts1.Broadcasts.Scheduled {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply {
    public struct LiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.GetQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.GetIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Scheduled.Reply.LiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
