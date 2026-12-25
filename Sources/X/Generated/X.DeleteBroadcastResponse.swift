public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
