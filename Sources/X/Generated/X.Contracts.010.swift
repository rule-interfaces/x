public import X_Types_1

extension X.Path.AccountActivity.Webhook {
    public struct User: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
        package let userId: String
    }
}

extension X.Path.AccountActivity.Webhook {
    public func user(_ userId: String) -> X.Path.AccountActivity.Webhook.User { .init(contract: contract, webhookId: webhookId, userId: userId) }
}
