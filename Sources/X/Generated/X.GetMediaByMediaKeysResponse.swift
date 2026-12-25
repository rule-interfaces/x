public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaByMediaKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Media]?
        public var errors: [X.Problem]?

        public init(data: [X.Media]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
