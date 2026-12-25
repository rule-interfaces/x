public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockUsersDmsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.BlockUsersDmsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.BlockUsersDmsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnblockUsersDmsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnblockUsersDmsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnblockUsersDmsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
