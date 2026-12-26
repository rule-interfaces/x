public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinalizeMediaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.FinalizeMediaUploadResponseData?
        public var errors: [X.Problem]?

        public init(data: X.FinalizeMediaUploadResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
