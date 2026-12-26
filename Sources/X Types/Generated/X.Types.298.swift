public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateAccountActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool

        public init(subscribed: Bool) {
            self.subscribed = subscribed
        }
    }
}
