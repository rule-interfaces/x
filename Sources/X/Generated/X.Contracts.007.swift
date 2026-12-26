public import X_Types_1

extension X.Path.AccountActivity.Webhook {
    public struct Subscriptions: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path.AccountActivity.Webhook {
    public var subscriptions: X.Path.AccountActivity.Webhook.Subscriptions { .init(contract: contract, webhookId: webhookId) }
}
