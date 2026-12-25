public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelScheduledCallResponseData: Hashable, Sendable, JSON.Coded {
        public var cancelled: Bool?

        public init(cancelled: Bool? = nil) {
            self.cancelled = cancelled
        }
    }
}
