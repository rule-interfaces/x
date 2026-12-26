public import X_Types_1

extension X.Path.SourceUser {
    public struct Blocking: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
    }
}

extension X.Path.SourceUser {
    public var blocking: X.Path.SourceUser.Blocking { .init(contract: contract, sourceUserId: sourceUserId) }
}
