public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatSettingsResponseDataAvSettingsAvCallPermissions: Hashable, Sendable, JSON.Coded {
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
