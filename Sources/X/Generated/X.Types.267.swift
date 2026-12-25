public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadAppendResponseData: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadFinalizeResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}
