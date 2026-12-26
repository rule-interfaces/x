public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreatePostDraftResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreatePostDraftResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
