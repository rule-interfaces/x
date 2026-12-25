public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Tweets.Label {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Tweets.Label.Stream.Request.GetQuery) async throws(X.Failure) -> X.StreamLabelsComplianceResponse
        }
    }
}

extension X.API.Tweets.Label.Stream: HTTP.Interface {}

extension X.API.Tweets.Label.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/label/stream"
        HTTP.Query.form(X.API.Tweets.Label.Stream.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Label.Stream {
    public enum Request {}
}

extension X.API.Tweets.Label.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var backfillMinutes: Int64?
        public var startTime: String?
        public var endTime: String?

        public init(backfillMinutes: Int64? = nil, startTime: String? = nil, endTime: String? = nil) {
            self.backfillMinutes = backfillMinutes
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
