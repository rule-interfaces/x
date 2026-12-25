public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatPinnedMessage: Hashable, Sendable, JSON.Coded {
        public var encodedEvent: String?

        public init(encodedEvent: String? = nil) {
            self.encodedEvent = encodedEvent
        }
    }
}
