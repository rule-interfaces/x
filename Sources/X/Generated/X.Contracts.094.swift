public import X_Types_1

extension X.Path.DmConversations {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.DmConversations {
    public func callAsFunction(_ id: String) -> X.Path.DmConversations.Item { .init(contract: contract, id: id) }
}
