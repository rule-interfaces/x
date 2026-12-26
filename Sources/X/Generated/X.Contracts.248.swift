public import X_Types_1

extension X.Path.SourceUser {
    public struct Following: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
    }
}

extension X.Path.SourceUser {
    public var following: X.Path.SourceUser.Following { .init(contract: contract, sourceUserId: sourceUserId) }
}
