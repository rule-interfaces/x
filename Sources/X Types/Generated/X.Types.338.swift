public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSettings: Hashable, Sendable, JSON.Coded {
        public var allowDmsFrom: String?
        public var alwaysAllowDmsFromSubscribers: Bool?
        public var avSettings: X.ChatSettingsAvSettings?
        public var dmQualityFilter: String?
        public var dmReceiptSettings: String?

        public init(
            allowDmsFrom: String? = nil,
            alwaysAllowDmsFromSubscribers: Bool? = nil,
            avSettings: X.ChatSettingsAvSettings? = nil,
            dmQualityFilter: String? = nil,
            dmReceiptSettings: String? = nil
        ) {
            self.allowDmsFrom = allowDmsFrom
            self.alwaysAllowDmsFromSubscribers = alwaysAllowDmsFromSubscribers
            self.avSettings = avSettings
            self.dmQualityFilter = dmQualityFilter
            self.dmReceiptSettings = dmReceiptSettings
        }
    }
}
