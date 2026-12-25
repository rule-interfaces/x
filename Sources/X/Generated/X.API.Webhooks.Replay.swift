public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Webhooks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replay: Replay.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Webhooks.Replay.Request.Create) async throws(X.Failure) -> X.CreateWebhookReplayJobResponse
        }
    }
}

extension X.API.Webhooks.Replay: HTTP.Interface {}

extension X.API.Webhooks.Replay.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/webhooks/replay"
        HTTP.Body.json(X.API.Webhooks.Replay.Request.Create.self)
    }
}

extension X.API.Webhooks.Replay {
    public enum Request {}
}

extension X.API.Webhooks.Replay.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fromDate: String
        public var toDate: String
        public var webhookId: String

        public init(fromDate: String, toDate: String, webhookId: String) {
            self.fromDate = fromDate
            self.toDate = toDate
            self.webhookId = webhookId
        }
    }
}
