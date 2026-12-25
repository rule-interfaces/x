public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBroadcastCohostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.BroadcastCohost]?
        public var errors: [X.Problem]?
        public var meta: X.GetBroadcastCohostsResponse.Meta?

        public init(data: [X.BroadcastCohost]? = nil, errors: [X.Problem]? = nil, meta: X.GetBroadcastCohostsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetBroadcastCohostsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteBroadcastCohostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.InviteBroadcastCohostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.InviteBroadcastCohostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
