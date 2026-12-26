public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnrepostPostResponseData: Hashable, Sendable, JSON.Coded {
        public var retweeted: Bool

        public init(retweeted: Bool) {
            self.retweeted = retweeted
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
