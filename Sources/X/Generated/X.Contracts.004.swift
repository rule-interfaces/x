public import X_Types_1

extension X.Path {
    public struct AccountActivity: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var accountActivity: X.Path.AccountActivity { .init(contract: contract) }
}

extension X.Path.AccountActivity {
    public struct Subscriptions: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.AccountActivity {
    public var subscriptions: X.Path.AccountActivity.Subscriptions { .init(contract: contract) }
}
