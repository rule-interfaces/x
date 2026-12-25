public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Activity {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Activity.Subscriptions.Request.GetQuery) async throws(X.Failure) -> X.GetActivitySubscriptionsResponse
            func create(_ request: X.API.Activity.Subscriptions.Request.Create) async throws(X.Failure) -> X.CreateActivitySubscriptionResponse
            func delete(_ query: X.API.Activity.Subscriptions.Request.DeleteQueryQuery) async throws(X.Failure) -> X.DeleteActivitySubscriptionsByIdsResponse
            func replace(subscriptionId: String, _ request: X.API.Activity.Subscriptions.Request.Replace) async throws(X.Failure) -> X.UpdateActivitySubscriptionResponse
            func delete(subscriptionId: String) async throws(X.Failure) -> X.DeleteActivitySubscriptionResponse
        }
    }
}

extension X.API.Activity.Subscriptions: HTTP.Interface {}

extension X.API.Activity.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/activity/subscriptions"
        HTTP.Query.form(X.API.Activity.Subscriptions.Request.GetQuery.self)
    }
}

extension X.API.Activity.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/activity/subscriptions"
        HTTP.Body.json(X.API.Activity.Subscriptions.Request.Create.self)
    }
}

extension X.API.Activity.Subscriptions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        HTTP.Query.form(X.API.Activity.Subscriptions.Request.DeleteQueryQuery.self)
    }
}

extension X.API.Activity.Subscriptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/activity/subscriptions"
        \.subscriptionId
        HTTP.Body.json(X.API.Activity.Subscriptions.Request.Replace.self)
    }
}

extension X.API.Activity.Subscriptions.DeleteSubscriptionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        \.subscriptionId
    }
}

extension X.API.Activity.Subscriptions {
    public enum Request {}
}

extension X.API.Activity.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        public var userId: String?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil, userId: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.userId = userId
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var filter: X.CreateActivitySubscriptionFilter
        public var expiresAt: String?
        public var tag: String?
        public var webhookId: String?

        public init(eventType: String, filter: X.CreateActivitySubscriptionFilter, expiresAt: String? = nil, tag: String? = nil, webhookId: String? = nil) {
            self.eventType = eventType
            self.filter = filter
            self.expiresAt = expiresAt
            self.tag = tag
            self.webhookId = webhookId
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>

        public init(ids: X.Joined<String>) {
            self.ids = ids
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var tag: String?
        public var webhookId: String?

        public init(tag: String? = nil, webhookId: String? = nil) {
            self.tag = tag
            self.webhookId = webhookId
        }
    }
}
