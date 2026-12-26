public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaceGeo: Hashable, Sendable, JSON.Coded {
        public var bbox: [Double]
        public var properties: JSON
        public var type: String

        public init(bbox: [Double], properties: JSON, type: String) {
            self.bbox = bbox
            self.properties = properties
            self.type = type
        }
    }
}
