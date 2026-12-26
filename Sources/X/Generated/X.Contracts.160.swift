public import X_Types_1

extension X.Path.Tweets {
    public struct Firehose: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var firehose: X.Path.Tweets.Firehose { .init(contract: contract) }
}
