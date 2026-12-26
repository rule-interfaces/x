public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSettingsAvSettings: Hashable, Sendable, JSON.Coded {
        public var avCallPermissions: X.ChatSettingsAvSettings.AvCallPermissions?
        public var hasAvCallsEnabled: Bool?
        public var hasEnhancedCallPrivacyEnabled: Bool?

        public init(avCallPermissions: X.ChatSettingsAvSettings.AvCallPermissions? = nil, hasAvCallsEnabled: Bool? = nil, hasEnhancedCallPrivacyEnabled: Bool? = nil) {
            self.avCallPermissions = avCallPermissions
            self.hasAvCallsEnabled = hasAvCallsEnabled
            self.hasEnhancedCallPrivacyEnabled = hasEnhancedCallPrivacyEnabled
        }
    }
}

extension X.ChatSettingsAvSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvCallPermissions: Hashable, Sendable, JSON.Coded {
        public var acceptCallsFromAddressbook: Bool?
        public var acceptCallsFromEveryone: Bool?
        public var acceptCallsFromFollowing: Bool?
        public var acceptCallsFromVerified: Bool?

        public init(acceptCallsFromAddressbook: Bool? = nil, acceptCallsFromEveryone: Bool? = nil, acceptCallsFromFollowing: Bool? = nil, acceptCallsFromVerified: Bool? = nil) {
            self.acceptCallsFromAddressbook = acceptCallsFromAddressbook
            self.acceptCallsFromEveryone = acceptCallsFromEveryone
            self.acceptCallsFromFollowing = acceptCallsFromFollowing
            self.acceptCallsFromVerified = acceptCallsFromVerified
        }
    }
}
