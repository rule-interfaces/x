public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAmplifyProgramsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetAmplifyProgramsResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.GetAmplifyProgramsResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAmplifyProgramResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetAmplifyProgramResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetAmplifyProgramResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaAnalyticsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.MediaAnalytics]?
        public var errors: [X.Problem]?

        public init(data: [X.MediaAnalytics]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
