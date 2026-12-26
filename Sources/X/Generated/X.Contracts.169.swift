public import X_Types_1

extension X.Path.Tweets {
    public struct Sample: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var sample: X.Path.Tweets.Sample { .init(contract: contract) }
}
