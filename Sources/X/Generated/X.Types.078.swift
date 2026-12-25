public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteConnectionsByUuidsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteConnectionsByUuidsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteConnectionsByUuidsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteConnectionsByEndpointResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteConnectionsByEndpointResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteConnectionsByEndpointResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
