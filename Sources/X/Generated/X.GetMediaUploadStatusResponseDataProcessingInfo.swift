public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaUploadStatusResponseDataProcessingInfo: Hashable, Sendable, JSON.Coded {
        public var checkAfterSecs: Int64?
        public var progressPercent: Int64?
        public var state: String?
        public var error: X.GetMediaUploadStatusResponseDataProcessingInfo.ErrorValue?

        public init(checkAfterSecs: Int64? = nil, progressPercent: Int64? = nil, state: String? = nil, error: X.GetMediaUploadStatusResponseDataProcessingInfo.ErrorValue? = nil) {
            self.checkAfterSecs = checkAfterSecs
            self.progressPercent = progressPercent
            self.state = state
            self.error = error
        }
    }
}

extension X.GetMediaUploadStatusResponseDataProcessingInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var name: String?
        public var message: String?

        public init(code: Int64? = nil, name: String? = nil, message: String? = nil) {
            self.code = code
            self.name = name
            self.message = message
        }
    }
}
