public import X_Types_1

extension X.Path.Tweets.Firehose.Stream {
    public struct Lang: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Firehose.Stream {
    public var lang: X.Path.Tweets.Firehose.Stream.Lang { .init(contract: contract) }
}
