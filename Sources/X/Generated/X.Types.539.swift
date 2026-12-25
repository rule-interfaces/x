public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserWithheldComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userWithheld: X.UserTakedownComplianceSchema

        public init(userWithheld: X.UserTakedownComplianceSchema) {
            self.userWithheld = userWithheld
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserScrubGeoSchema: Hashable, Sendable, JSON.Coded {
        public var scrubGeo: X.UserScrubGeoObjectSchema

        public init(scrubGeo: X.UserScrubGeoObjectSchema) {
            self.scrubGeo = scrubGeo
        }
    }
}
