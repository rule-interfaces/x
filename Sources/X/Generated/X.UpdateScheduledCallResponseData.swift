public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledCallResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool?

        public init(updated: Bool? = nil) {
            self.updated = updated
        }
    }
}
