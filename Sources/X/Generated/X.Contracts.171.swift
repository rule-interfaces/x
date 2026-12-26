public import X_Types_1

extension X.Path.Tweets {
    public struct Sample10: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var sample10: X.Path.Tweets.Sample10 { .init(contract: contract) }
}
