public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Invites: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var invites: X.Path.Chat.Conversations.Item.Invites { .init(contract: contract, id: id) }
}
