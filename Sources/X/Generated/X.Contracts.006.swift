public import X_Types_1

extension X.Path.AccountActivity {
    public struct Webhooks: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.AccountActivity {
    public var webhooks: X.Path.AccountActivity.Webhooks { .init(contract: contract) }
}

extension X.Path.AccountActivity {
    public struct Webhook: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path.AccountActivity {
    public func webhook(_ webhookId: String) -> X.Path.AccountActivity.Webhook { .init(contract: contract, webhookId: webhookId) }
}
