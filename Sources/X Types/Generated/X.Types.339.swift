public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatSettingsResponseData: Hashable, Sendable, JSON.Coded {
        public var allowDmsFrom: X.UpdateChatSettingsResponseData.AllowDmsFrom?
        public var alwaysAllowDmsFromSubscribers: Bool?
        public var avSettings: X.UpdateChatSettingsResponseDataAvSettings?
        public var dmQualityFilter: X.UpdateChatSettingsResponseData.DmQualityFilter?
        public var dmReceiptSettings: X.UpdateChatSettingsResponseData.DmReceiptSettings?

        public init(
            allowDmsFrom: X.UpdateChatSettingsResponseData.AllowDmsFrom? = nil,
            alwaysAllowDmsFromSubscribers: Bool? = nil,
            avSettings: X.UpdateChatSettingsResponseDataAvSettings? = nil,
            dmQualityFilter: X.UpdateChatSettingsResponseData.DmQualityFilter? = nil,
            dmReceiptSettings: X.UpdateChatSettingsResponseData.DmReceiptSettings? = nil
        ) {
            self.allowDmsFrom = allowDmsFrom
            self.alwaysAllowDmsFromSubscribers = alwaysAllowDmsFromSubscribers
            self.avSettings = avSettings
            self.dmQualityFilter = dmQualityFilter
            self.dmReceiptSettings = dmReceiptSettings
        }
    }
}

extension X.UpdateChatSettingsResponseData.AllowDmsFrom {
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

extension X.UpdateChatSettingsResponseData.DmQualityFilter {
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

extension X.UpdateChatSettingsResponseData.DmReceiptSettings {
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

extension X.UpdateChatSettingsResponseData {
    public enum AllowDmsFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case verified
        case following
        case other(String)
    }
}

extension X.UpdateChatSettingsResponseData {
    public enum DmQualityFilter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension X.UpdateChatSettingsResponseData {
    public enum DmReceiptSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allEnabled
        case allDisabled
        case other(String)
    }
}
