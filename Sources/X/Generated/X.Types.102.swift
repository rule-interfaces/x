public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNewsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.News?
        public var errors: [X.Problem]?

        public init(data: X.News? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateCommunityNotesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.EvaluateCommunityNotesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.EvaluateCommunityNotesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommunityNotesQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetCommunityNotesQuotaResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetCommunityNotesQuotaResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
