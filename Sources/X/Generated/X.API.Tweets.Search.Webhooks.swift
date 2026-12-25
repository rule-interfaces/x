public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Tweets.Search {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetWebhooksStreamLinksResponse
            func update(webhookId: String) async throws(X.Failure) -> X.CreateWebhooksStreamLinkResponse
            func delete(webhookId: String) async throws(X.Failure) -> X.DeleteWebhooksStreamLinkResponse
        }
    }
}

extension X.API.Tweets.Search.Webhooks: HTTP.Interface {}

extension X.API.Tweets.Search.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/search/webhooks"
    }
}

extension X.API.Tweets.Search.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets/search/webhooks"
        \.webhookId
    }
}

extension X.API.Tweets.Search.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/tweets/search/webhooks"
        \.webhookId
    }
}
