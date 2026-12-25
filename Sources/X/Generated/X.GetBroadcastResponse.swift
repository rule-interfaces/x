public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Broadcast?
        public var errors: [X.Problem]?

        public init(data: X.Broadcast? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
