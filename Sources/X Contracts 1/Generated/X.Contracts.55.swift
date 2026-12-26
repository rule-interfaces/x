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

extension XContracts1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts1.Chat.Settings.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Settings.Reply.GetHeaders, X.GetChatSettingsResponse>
            func replace(
                _ request: XContracts1.Chat.Settings.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Settings.Reply.ReplaceHeaders, X.UpdateChatSettingsResponse>
        }
    }
}

extension XContracts1.Chat.Settings: HTTP.Interface {}

extension XContracts1.Chat.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/settings"
        HTTP.Query.form(XContracts1.Chat.Settings.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Settings.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatSettingsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Settings.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatSettingsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/settings"
        HTTP.Body.json(XContracts1.Chat.Settings.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Settings.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateChatSettingsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Settings.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateChatSettingsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Settings {
    public enum Request {}
}

extension XContracts1.Chat.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_settings.fields")
        public var chatSettingsFields: X.Joined<XContracts1.Chat.Settings.Request.GetQuery.ChatSettingsFields>?

        public init(chatSettingsFields: X.Joined<XContracts1.Chat.Settings.Request.GetQuery.ChatSettingsFields>? = nil) {
            self.chatSettingsFields = chatSettingsFields
        }
    }
}

extension XContracts1.Chat.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowDmsFrom: XContracts1.Chat.Settings.Request.Replace.AllowDmsFrom?
        public var alwaysAllowDmsFromSubscribers: Bool?
        public var avSettings: X.UpdateChatSettingsAvSettings?
        public var dmQualityFilter: XContracts1.Chat.Settings.Request.Replace.DmQualityFilter?
        public var dmReceiptSettings: XContracts1.Chat.Settings.Request.Replace.DmReceiptSettings?

        public init(
            allowDmsFrom: XContracts1.Chat.Settings.Request.Replace.AllowDmsFrom? = nil,
            alwaysAllowDmsFromSubscribers: Bool? = nil,
            avSettings: X.UpdateChatSettingsAvSettings? = nil,
            dmQualityFilter: XContracts1.Chat.Settings.Request.Replace.DmQualityFilter? = nil,
            dmReceiptSettings: XContracts1.Chat.Settings.Request.Replace.DmReceiptSettings? = nil
        ) {
            self.allowDmsFrom = allowDmsFrom
            self.alwaysAllowDmsFromSubscribers = alwaysAllowDmsFromSubscribers
            self.avSettings = avSettings
            self.dmQualityFilter = dmQualityFilter
            self.dmReceiptSettings = dmReceiptSettings
        }
    }
}

extension XContracts1.Chat.Settings {
    public enum Reply {}
}

extension XContracts1.Chat.Settings.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Settings.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Settings.Request.GetQuery.ChatSettingsFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Settings.Request.GetQuery {
    public enum ChatSettingsFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowDmsFrom = "allow_dms_from"
        case alwaysAllowDmsFromSubscribers = "always_allow_dms_from_subscribers"
        case avSettings = "av_settings"
        case dmQualityFilter = "dm_quality_filter"
        case dmReceiptSettings = "dm_receipt_settings"
    }
}

extension XContracts1.Chat.Settings.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Settings.Reply.GetHeaders {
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

extension XContracts1.Chat.Settings.Request.Replace.AllowDmsFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "verified": .verified
            case "following": .following
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .verified: "verified"
        case .following: "following"
        case .other(let value): value
        }
    }
}

extension XContracts1.Chat.Settings.Request.Replace.DmQualityFilter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension XContracts1.Chat.Settings.Request.Replace.DmReceiptSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all_enabled": .allEnabled
            case "all_disabled": .allDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allEnabled: "all_enabled"
        case .allDisabled: "all_disabled"
        case .other(let value): value
        }
    }
}

extension XContracts1.Chat.Settings.Request.Replace {
    public enum AllowDmsFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case verified
        case following
        case other(String)
    }
}

extension XContracts1.Chat.Settings.Request.Replace {
    public enum DmQualityFilter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension XContracts1.Chat.Settings.Request.Replace {
    public enum DmReceiptSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allEnabled
        case allDisabled
        case other(String)
    }
}

extension XContracts1.Chat.Settings.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Settings.Reply.ReplaceHeaders {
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
