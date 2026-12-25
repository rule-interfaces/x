public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension X.API.Tweets.Compliance {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: X.API.Tweets.Compliance.Stream.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Compliance.Stream.Reply.GetHeaders, X.StreamPostsComplianceResponse>
        }
    }
}

extension X.API.Tweets.Compliance.Stream: HTTP.Interface {}

extension X.API.Tweets.Compliance.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/compliance/stream"
        HTTP.Query.form(X.API.Tweets.Compliance.Stream.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Tweets.Compliance.Stream.Reply.GetHeaders>, HTTP.Reply.JSON<X.StreamPostsComplianceResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Tweets.Compliance.Stream.Reply.GetHeaders.self), HTTP.Reply.JSON(X.StreamPostsComplianceResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Tweets.Compliance.Stream {
    public enum Request {}
}

extension X.API.Tweets.Compliance.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partition: Int64
        public var backfillMinutes: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(partition: Int64, backfillMinutes: Int64? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.partition = partition
            self.backfillMinutes = backfillMinutes
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension X.API.Tweets.Compliance.Stream {
    public enum Reply {}
}

extension X.API.Tweets.Compliance.Stream.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}
