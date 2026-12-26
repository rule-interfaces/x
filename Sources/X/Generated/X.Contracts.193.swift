public import X_Types_1

extension X.Path.Users {
    public struct Compliance: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var compliance: X.Path.Users.Compliance { .init(contract: contract) }
}
