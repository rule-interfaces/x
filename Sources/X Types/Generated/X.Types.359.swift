public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var capResetDay: Int64?
        public var dailyClientAppUsage: [X.Usage.DailyClientAppUsage]?
        public var dailyProjectUsage: X.UsageDailyProjectUsage?
        public var projectCap: String?
        public var projectId: String?
        public var projectUsage: String?

        public init(
            capResetDay: Int64? = nil,
            dailyClientAppUsage: [X.Usage.DailyClientAppUsage]? = nil,
            dailyProjectUsage: X.UsageDailyProjectUsage? = nil,
            projectCap: String? = nil,
            projectId: String? = nil,
            projectUsage: String? = nil
        ) {
            self.capResetDay = capResetDay
            self.dailyClientAppUsage = dailyClientAppUsage
            self.dailyProjectUsage = dailyProjectUsage
            self.projectCap = projectCap
            self.projectId = projectId
            self.projectUsage = projectUsage
        }
    }
}

extension X.Usage.DailyClientAppUsage {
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

extension X.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyClientAppUsage: Hashable, Sendable, JSON.Coded {
        public var usageResultCount: Int64
        public var clientAppId: String?
        public var usage: [X.Usage.DailyClientAppUsage.Usage]?

        public init(usageResultCount: Int64, clientAppId: String? = nil, usage: [X.Usage.DailyClientAppUsage.Usage]? = nil) {
            self.usageResultCount = usageResultCount
            self.clientAppId = clientAppId
            self.usage = usage
        }
    }
}
