public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool

        public init(subscribed: Bool) {
            self.subscribed = subscribed
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool

        public init(subscribed: Bool) {
            self.subscribed = subscribed
        }
    }
}
