public import X_Types_1

extension X.Path {
    public struct Chat: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var chat: X.Path.Chat { .init(contract: contract) }
}
