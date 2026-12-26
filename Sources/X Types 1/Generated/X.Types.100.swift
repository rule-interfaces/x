public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptChatMessageRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool

        public init(accepted: Bool) {
            self.accepted = accepted
        }
    }
}
