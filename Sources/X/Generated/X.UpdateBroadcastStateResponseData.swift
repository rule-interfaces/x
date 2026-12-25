public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastStateResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var state: String

        public init(id: String, state: String) {
            self.id = id
            self.state = state
        }
    }
}
