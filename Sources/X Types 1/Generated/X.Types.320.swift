public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostGeo: Hashable, Sendable, JSON.Coded {
        public var coordinates: X.PostGeo.Coordinates?
        public var placeId: String?

        public init(coordinates: X.PostGeo.Coordinates? = nil, placeId: String? = nil) {
            self.coordinates = coordinates
            self.placeId = placeId
        }
    }
}

extension X.PostGeo.Coordinates.TypeValue {
    public var description: String { rawValue }
}

extension X.PostGeo.Coordinates {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case point = "Point"
    }
}

extension X.PostGeo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coordinates: Hashable, Sendable, JSON.Coded {
        public var coordinates: [Double]
        public let type: X.PostGeo.Coordinates.TypeValue

        public init(coordinates: [Double]) {
            self.coordinates = coordinates
            self.type = .point
        }

        private init(coordinates: [Double], type: X.PostGeo.Coordinates.TypeValue) {
            self.coordinates = coordinates
            self.type = type
        }
    }
}
