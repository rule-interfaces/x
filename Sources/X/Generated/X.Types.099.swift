public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMediaSubtitlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteMediaSubtitlesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteMediaSubtitlesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitializeMediaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.InitializeMediaUploadResponseData?
        public var errors: [X.Problem]?

        public init(data: X.InitializeMediaUploadResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaUploadStatusResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetMediaUploadStatusResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetMediaUploadStatusResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
