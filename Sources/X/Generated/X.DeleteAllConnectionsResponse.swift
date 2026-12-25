public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAllConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteAllConnectionsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteAllConnectionsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
