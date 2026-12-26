public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteChatUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.MuteChatUserResponseData?
        public var errors: [X.Problem]?

        public init(data: X.MuteChatUserResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteChatUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnmuteChatUserResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnmuteChatUserResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
