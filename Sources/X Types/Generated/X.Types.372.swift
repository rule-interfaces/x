public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateWebhooksResponseData: Hashable, Sendable, JSON.Coded {
        public var valid: Bool

        public init(valid: Bool) {
            self.valid = valid
        }
    }
}
