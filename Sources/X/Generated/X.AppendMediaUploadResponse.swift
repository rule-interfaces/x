public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendMediaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.AppendMediaUploadResponseData?
        public var errors: [X.Problem]?

        public init(data: X.AppendMediaUploadResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
