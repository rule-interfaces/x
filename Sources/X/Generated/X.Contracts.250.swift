public import X_Types_1

extension X.Path.SourceUser {
    public struct Muting: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
    }
}

extension X.Path.SourceUser {
    public var muting: X.Path.SourceUser.Muting { .init(contract: contract, sourceUserId: sourceUserId) }
}
