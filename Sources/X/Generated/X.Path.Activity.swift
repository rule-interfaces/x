public import Form

extension X.Path {
    public struct Activity: Sendable {
        let contract: X.API
        public var stream: X.Path.Activity.Stream { .init(contract: contract) }
        public var subscriptions: X.Path.Activity.Subscriptions { .init(contract: contract) }
        public func subscription(_ subscriptionId: String) -> X.Path.Activity.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }

        public struct Stream: Sendable {
            let contract: X.API
            public func get(backfillMinutes: Int64? = nil, startTime: String? = nil, endTime: String? = nil) async throws(X.Failure) -> X.ActivityStreamResponse {
                try await self.contract.activity.stream.get(X.API.Activity.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
            }
        }

        public struct Subscriptions: Sendable {
            let contract: X.API
            public func get(maxResults: Int64? = nil, paginationToken: String? = nil, userId: String? = nil) async throws(X.Failure) -> X.GetActivitySubscriptionsResponse {
                try await self.contract.activity.subscriptions.get(X.API.Activity.Subscriptions.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userId: userId))
            }
            public func create(
                eventType: String,
                filter: X.CreateActivitySubscriptionFilter,
                expiresAt: String? = nil,
                tag: String? = nil,
                webhookId: String? = nil
            ) async throws(X.Failure) -> X.CreateActivitySubscriptionResponse {
                try await self.contract.activity.subscriptions.create(
                    X.API.Activity.Subscriptions.Request.Create(eventType: eventType, filter: filter, expiresAt: expiresAt, tag: tag, webhookId: webhookId)
                )
            }
            public func delete(ids: X.Joined<String>) async throws(X.Failure) -> X.DeleteActivitySubscriptionsByIdsResponse {
                try await self.contract.activity.subscriptions.delete(X.API.Activity.Subscriptions.Request.DeleteQueryQuery(ids: ids))
            }
        }

        public struct Subscription: Sendable {
            let contract: X.API
            let subscriptionId: String
            public func replace(tag: String? = nil, webhookId: String? = nil) async throws(X.Failure) -> X.UpdateActivitySubscriptionResponse {
                try await self.contract.activity.subscriptions.replace(subscriptionId: self.subscriptionId, X.API.Activity.Subscriptions.Request.Replace(tag: tag, webhookId: webhookId))
            }
            public func delete() async throws(X.Failure) -> X.DeleteActivitySubscriptionResponse { try await self.contract.activity.subscriptions.delete(subscriptionId: self.subscriptionId) }
        }
    }
}
