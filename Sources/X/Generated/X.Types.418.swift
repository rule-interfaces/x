public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionsResponseDataSubscriptions: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Place: Hashable, Sendable, JSON.Coded {
        public var containedWithin: [String]?
        public var country: String?
        public var countryCode: String?
        public var fullName: String?
        public var geo: X.PlaceGeo?
        public var id: String?
        public var name: String?
        public var placeType: String?

        public init(
            containedWithin: [String]? = nil,
            country: String? = nil,
            countryCode: String? = nil,
            fullName: String? = nil,
            geo: X.PlaceGeo? = nil,
            id: String? = nil,
            name: String? = nil,
            placeType: String? = nil
        ) {
            self.containedWithin = containedWithin
            self.country = country
            self.countryCode = countryCode
            self.fullName = fullName
            self.geo = geo
            self.id = id
            self.name = name
            self.placeType = placeType
        }
    }
}
