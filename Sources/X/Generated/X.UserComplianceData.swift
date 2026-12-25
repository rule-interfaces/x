public import JSON

extension X {
    public enum UserComplianceData: Hashable, Sendable, JSON.Coded {
        indirect case userProtectComplianceSchema(X.UserProtectComplianceSchema)
        indirect case userUnprotectComplianceSchema(X.UserUnprotectComplianceSchema)
        indirect case userDeleteComplianceSchema(X.UserDeleteComplianceSchema)
        indirect case userUndeleteComplianceSchema(X.UserUndeleteComplianceSchema)
        indirect case userSuspendComplianceSchema(X.UserSuspendComplianceSchema)
        indirect case userUnsuspendComplianceSchema(X.UserUnsuspendComplianceSchema)
        indirect case userWithheldComplianceSchema(X.UserWithheldComplianceSchema)
        indirect case userScrubGeoSchema(X.UserScrubGeoSchema)
        indirect case userProfileModificationComplianceSchema(X.UserProfileModificationComplianceSchema)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["user_protect"]) { return .userProtectComplianceSchema(try X.UserProtectComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_unprotect"]) { return .userUnprotectComplianceSchema(try X.UserUnprotectComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_delete"]) { return .userDeleteComplianceSchema(try X.UserDeleteComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_undelete"]) { return .userUndeleteComplianceSchema(try X.UserUndeleteComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_suspend"]) { return .userSuspendComplianceSchema(try X.UserSuspendComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_unsuspend"]) { return .userUnsuspendComplianceSchema(try X.UserUnsuspendComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_withheld"]) { return .userWithheldComplianceSchema(try X.UserWithheldComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["scrub_geo"]) { return .userScrubGeoSchema(try X.UserScrubGeoSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["user_profile_modification"]) {
                        return .userProfileModificationComplianceSchema(try X.UserProfileModificationComplianceSchema.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .userProtectComplianceSchema(let value): try X.UserProtectComplianceSchema.coder.json(value)
                    case .userUnprotectComplianceSchema(let value): try X.UserUnprotectComplianceSchema.coder.json(value)
                    case .userDeleteComplianceSchema(let value): try X.UserDeleteComplianceSchema.coder.json(value)
                    case .userUndeleteComplianceSchema(let value): try X.UserUndeleteComplianceSchema.coder.json(value)
                    case .userSuspendComplianceSchema(let value): try X.UserSuspendComplianceSchema.coder.json(value)
                    case .userUnsuspendComplianceSchema(let value): try X.UserUnsuspendComplianceSchema.coder.json(value)
                    case .userWithheldComplianceSchema(let value): try X.UserWithheldComplianceSchema.coder.json(value)
                    case .userScrubGeoSchema(let value): try X.UserScrubGeoSchema.coder.json(value)
                    case .userProfileModificationComplianceSchema(let value): try X.UserProfileModificationComplianceSchema.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
