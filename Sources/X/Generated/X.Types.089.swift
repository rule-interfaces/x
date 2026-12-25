public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddListsMemberResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.AddListsMemberResponseData?
        public var errors: [X.Problem]?

        public init(data: X.AddListsMemberResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveListsMemberByUserIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RemoveListsMemberByUserIdResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RemoveListsMemberByUserIdResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
