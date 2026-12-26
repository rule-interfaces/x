public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserScrubGeoSchema: Hashable, Sendable, JSON.Coded {
        public var scrubGeo: X.UserScrubGeoObjectSchema

        public init(scrubGeo: X.UserScrubGeoObjectSchema) {
            self.scrubGeo = scrubGeo
        }
    }
}
