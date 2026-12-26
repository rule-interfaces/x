public import X_Types_1

extension X.Path.Likes {
    public struct Firehose: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes {
    public var firehose: X.Path.Likes.Firehose { .init(contract: contract) }
}
