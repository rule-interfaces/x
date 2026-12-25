public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.GetUserSourceResponseDataSource

        public init(source: X.GetUserSourceResponseDataSource) {
            self.source = source
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.UpdateUserSourceResponseDataSource

        public init(source: X.UpdateUserSourceResponseDataSource) {
            self.source = source
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhookReplayJobResponseData: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var jobId: String

        public init(createdAt: String, jobId: String) {
            self.createdAt = createdAt
            self.jobId = jobId
        }
    }
}
