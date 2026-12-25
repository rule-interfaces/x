public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageDailyProjectUsage: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var usage: [X.UsageDailyProjectUsage.Usage]?

        public init(projectId: String? = nil, usage: [X.UsageDailyProjectUsage.Usage]? = nil) {
            self.projectId = projectId
            self.usage = usage
        }
    }
}

extension X.UsageDailyProjectUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var usage: String?

        public init(date: String, usage: String? = nil) {
            self.date = date
            self.usage = usage
        }
    }
}
