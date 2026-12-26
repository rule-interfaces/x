public import X_Types_1

extension X.Path {
    public struct Tweet: Sendable {
        package let contract: XContracts.API
        package let tweetId: String
    }
}

extension X.Path {
    public func tweet(_ tweetId: String) -> X.Path.Tweet { .init(contract: contract, tweetId: tweetId) }
}
