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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelScheduledCallResponseData: Hashable, Sendable, JSON.Coded {
        public var cancelled: Bool?

        public init(cancelled: Bool? = nil) {
            self.cancelled = cancelled
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RespondToScheduledCallResponseData: Hashable, Sendable, JSON.Coded {
        public var response: String?

        public init(response: String? = nil) {
            self.response = response
        }
    }
}
