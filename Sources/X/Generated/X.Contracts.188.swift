public import HTTP
public import HTTP_Router_Reply
public import JSON

extension X.Path {
    public struct AccountActivity: Sendable {
        let contract: X.API
        public var subscriptions: X.Path.AccountActivity.Subscriptions { .init(contract: contract) }
        public var webhooks: X.Path.AccountActivity.Webhooks { .init(contract: contract) }
        public func webhook(_ webhookId: String) -> X.Path.AccountActivity.Webhook { .init(contract: contract, webhookId: webhookId) }

        public struct Subscriptions: Sendable {
            let contract: X.API
            public var count: X.Path.AccountActivity.Subscriptions.Count { .init(contract: contract) }

            public struct Count: Sendable {
                let contract: X.API
                public func get() async throws(X.Failure) -> X.GetAccountActivitySubscriptionCountResponse { try await self.contract.accountActivity.subscriptions.count.get().body }
                public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.AccountActivity.Subscriptions.Count.Reply.GetHeaders, X.GetAccountActivitySubscriptionCountResponse> {
                    try await self.contract.accountActivity.subscriptions.count.get()
                }
            }
        }

        public struct Webhooks: Sendable {
            let contract: X.API
        }

        public struct Webhook: Sendable {
            let contract: X.API
            let webhookId: String
            public var subscriptions: X.Path.AccountActivity.Webhook.Subscriptions { .init(contract: contract, webhookId: webhookId) }
            public func user(_ userId: String) -> X.Path.AccountActivity.Webhook.User { .init(contract: contract, webhookId: webhookId, userId: userId) }

            public struct Subscriptions: Sendable {
                let contract: X.API
                let webhookId: String
                public var all: X.Path.AccountActivity.Webhook.Subscriptions.All { .init(contract: contract, webhookId: webhookId) }

                public struct All: Sendable {
                    let contract: X.API
                    let webhookId: String
                    public var list: X.Path.AccountActivity.Webhook.Subscriptions.All.List { .init(contract: contract, webhookId: webhookId) }
                    public func get() async throws(X.Failure) -> X.ValidateAccountActivitySubscriptionResponse {
                        try await self.contract.accountActivity.webhooks.subscriptions.all.get(webhookId: self.webhookId).body
                    }
                    public func create(_ request: JSON) async throws(X.Failure) -> X.CreateAccountActivitySubscriptionResponse {
                        try await self.contract.accountActivity.webhooks.subscriptions.all.create(webhookId: self.webhookId, request).body
                    }
                    public func getReply() async throws(X.Failure)
                        -> HTTP.Reply.Message<X.API.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders, X.ValidateAccountActivitySubscriptionResponse>
                    { try await self.contract.accountActivity.webhooks.subscriptions.all.get(webhookId: self.webhookId) }
                    public func createReply(
                        _ request: JSON
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders, X.CreateAccountActivitySubscriptionResponse> {
                        try await self.contract.accountActivity.webhooks.subscriptions.all.create(webhookId: self.webhookId, request)
                    }

                    public struct List: Sendable {
                        let contract: X.API
                        let webhookId: String
                        public func get() async throws(X.Failure) -> X.GetAccountActivitySubscriptionsResponse {
                            try await self.contract.accountActivity.webhooks.subscriptions.all.list.get(webhookId: self.webhookId).body
                        }
                        public func getReply() async throws(X.Failure)
                            -> HTTP.Reply.Message<X.API.AccountActivity.Webhooks.Subscriptions.All.List.Reply.GetHeaders, X.GetAccountActivitySubscriptionsResponse>
                        { try await self.contract.accountActivity.webhooks.subscriptions.all.list.get(webhookId: self.webhookId) }
                    }
                }
            }

            public struct User: Sendable {
                let contract: X.API
                let webhookId: String
                let userId: String
                public var all: X.Path.AccountActivity.Webhook.User.All { .init(contract: contract, webhookId: webhookId, userId: userId) }

                public struct All: Sendable {
                    let contract: X.API
                    let webhookId: String
                    let userId: String
                    public func delete() async throws(X.Failure) -> X.DeleteAccountActivitySubscriptionResponse {
                        try await self.contract.accountActivity.webhooks.subscriptions.all.delete(webhookId: self.webhookId, userId: self.userId).body
                    }
                    public func deleteReply() async throws(X.Failure)
                        -> HTTP.Reply.Message<X.API.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders, X.DeleteAccountActivitySubscriptionResponse>
                    { try await self.contract.accountActivity.webhooks.subscriptions.all.delete(webhookId: self.webhookId, userId: self.userId) }
                }
            }
        }
    }
}
