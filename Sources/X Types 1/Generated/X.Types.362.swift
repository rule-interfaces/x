public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendActivityLocation: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var woeid: Int64
        public var country: String?
        public var countryCode: String?
        public var parentId: Int64?
        public var placeType: X.TrendActivityLocation.PlaceType?

        public init(name: String, woeid: Int64, country: String? = nil, countryCode: String? = nil, parentId: Int64? = nil, placeType: X.TrendActivityLocation.PlaceType? = nil) {
            self.name = name
            self.woeid = woeid
            self.country = country
            self.countryCode = countryCode
            self.parentId = parentId
            self.placeType = placeType
        }
    }
}

extension X.TrendActivityLocation.PlaceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "town": .town
            case "country": .country
            case "supername": .supername
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .town: "town"
        case .country: "country"
        case .supername: "supername"
        case .other(let value): value
        }
    }
}

extension X.TrendActivityLocation {
    public enum PlaceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case town
        case country
        case supername
        case other(String)
    }
}
