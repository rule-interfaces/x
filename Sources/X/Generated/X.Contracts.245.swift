public import X_Types_1

extension X.Path {
    public struct SourceUser: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
    }
}

extension X.Path {
    public func sourceUser(_ sourceUserId: String) -> X.Path.SourceUser { .init(contract: contract, sourceUserId: sourceUserId) }
}
