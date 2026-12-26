public import X_Types_1

extension X.Path.Likes {
    public struct Sample10: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes {
    public var sample10: X.Path.Likes.Sample10 { .init(contract: contract) }
}
