public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePostDraftResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeletePostDraftResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeletePostDraftResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRegionResponse: Hashable, Sendable, JSON.Coded {
        public var region: X.GetRegionResponse.Region

        public init(region: X.GetRegionResponse.Region) {
            self.region = region
        }
    }
}

extension X.GetRegionResponse {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case usEastminusOne
        case usWest2
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "us-east-1": .usEastminusOne
                case "us-west-2": .usWest2
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .usEastminusOne: "us-east-1"
            case .usWest2: "us-west-2"
            case .other(let value): value
            }
        }
    }
}
