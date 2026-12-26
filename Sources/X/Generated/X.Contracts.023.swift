public import X_Types_1

extension X.Path.Broadcasts {
    public struct Chat: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Broadcasts {
    public var chat: X.Path.Broadcasts.Chat { .init(contract: contract) }
}
