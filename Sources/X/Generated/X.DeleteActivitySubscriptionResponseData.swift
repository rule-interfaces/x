public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteActivitySubscriptionResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
