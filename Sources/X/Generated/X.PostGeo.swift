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

extension X.PostGeo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coordinates: Hashable, Sendable, JSON.Coded {
        public var coordinates: [Double]
        public var type: String

        public init(coordinates: [Double], type: String) {
            self.coordinates = coordinates
            self.type = type
        }
    }
}
