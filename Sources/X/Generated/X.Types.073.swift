public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatSettingsAvSettings: Hashable, Sendable, JSON.Coded {
        public var avCallPermissions: X.UpdateChatSettingsAvSettingsAvCallPermissions?
        public var hasAvCallsEnabled: Bool?
        public var hasEnhancedCallPrivacyEnabled: Bool?

        public init(avCallPermissions: X.UpdateChatSettingsAvSettingsAvCallPermissions? = nil, hasAvCallsEnabled: Bool? = nil, hasEnhancedCallPrivacyEnabled: Bool? = nil) {
            self.avCallPermissions = avCallPermissions
            self.hasAvCallsEnabled = hasAvCallsEnabled
            self.hasEnhancedCallPrivacyEnabled = hasEnhancedCallPrivacyEnabled
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateChatSettingsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateChatSettingsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
