public import X_Types_1

extension X.Path.Tweets {
    public struct Search: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var search: X.Path.Tweets.Search { .init(contract: contract) }
}
