public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.MediaUploadResponseData?
        public var errors: [X.Problem]?

        public init(data: X.MediaUploadResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
