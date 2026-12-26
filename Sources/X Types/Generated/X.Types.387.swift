public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatSettingsResponseDataAvSettings: Hashable, Sendable, JSON.Coded {
        public var avCallPermissions: X.UpdateChatSettingsResponseDataAvSettingsAvCallPermissions?
        public var hasAvCallsEnabled: Bool?
        public var hasEnhancedCallPrivacyEnabled: Bool?

        public init(avCallPermissions: X.UpdateChatSettingsResponseDataAvSettingsAvCallPermissions? = nil, hasAvCallsEnabled: Bool? = nil, hasEnhancedCallPrivacyEnabled: Bool? = nil) {
            self.avCallPermissions = avCallPermissions
            self.hasAvCallsEnabled = hasAvCallsEnabled
            self.hasEnhancedCallPrivacyEnabled = hasEnhancedCallPrivacyEnabled
        }
    }
}
