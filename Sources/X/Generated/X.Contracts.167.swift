public import X_Types_1

extension X.Path.Tweets {
    public struct Label: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var label: X.Path.Tweets.Label { .init(contract: contract) }
}
