public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRuleCountsResponseData: Hashable, Sendable, JSON.Coded {
        public var capPerClientApp: String
        public var capPerProject: String
        public var clientAppRulesCount: X.GetRuleCountsResponseDataClientAppRulesCount
        public var projectRulesCount: String
        public var allProjectClientApps: [X.GetRuleCountsResponseDataAllProjectClientApps]?

        public init(
            capPerClientApp: String,
            capPerProject: String,
            clientAppRulesCount: X.GetRuleCountsResponseDataClientAppRulesCount,
            projectRulesCount: String,
            allProjectClientApps: [X.GetRuleCountsResponseDataAllProjectClientApps]? = nil
        ) {
            self.capPerClientApp = capPerClientApp
            self.capPerProject = capPerProject
            self.clientAppRulesCount = clientAppRulesCount
            self.projectRulesCount = projectRulesCount
            self.allProjectClientApps = allProjectClientApps
        }
    }
}
