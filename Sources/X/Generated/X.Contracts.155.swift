public import X_Types_1

extension X.Path.Tweets {
    public struct Compliance: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var compliance: X.Path.Tweets.Compliance { .init(contract: contract) }
}
