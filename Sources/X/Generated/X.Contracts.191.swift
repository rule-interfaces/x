public import X_Types_1

extension X.Path.Users.By {
    public struct Username: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users.By {
    public var username: X.Path.Users.By.Username { .init(contract: contract) }
}
