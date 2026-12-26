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
public import X_Types
public import X_Types_1

extension XContracts3.Tweets.Counts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recent: Recent.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts3.Tweets.Counts.Recent.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Counts.Recent.Reply.GetHeaders, X.GetPostsCountsRecentResponse>
        }
    }
}

extension XContracts3.Tweets.Counts.Recent: HTTP.Interface {}

extension XContracts3.Tweets.Counts.Recent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/counts/recent"
        HTTP.Query.form(XContracts3.Tweets.Counts.Recent.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Counts.Recent.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetPostsCountsRecentResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Counts.Recent.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetPostsCountsRecentResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Counts.Recent {
    public enum Request {}
}

extension XContracts3.Tweets.Counts.Recent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinceId: String?
        public var untilId: String?
        public var nextToken: String?
        public var paginationToken: String?
        public var granularity: XContracts3.Tweets.Counts.Recent.Request.GetQuery.Granularity?
        @Named("search_count.fields")
        public var searchCountFields: String?

        public init(
            query: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceId: String? = nil,
            untilId: String? = nil,
            nextToken: String? = nil,
            paginationToken: String? = nil,
            granularity: XContracts3.Tweets.Counts.Recent.Request.GetQuery.Granularity? = nil,
            searchCountFields: String? = nil
        ) {
            self.query = query
            self.startTime = startTime
            self.endTime = endTime
            self.sinceId = sinceId
            self.untilId = untilId
            self.nextToken = nextToken
            self.paginationToken = paginationToken
            self.granularity = granularity
            self.searchCountFields = searchCountFields
        }
    }
}

extension XContracts3.Tweets.Counts.Recent {
    public enum Reply {}
}

extension XContracts3.Tweets.Counts.Recent.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Counts.Recent.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Counts.Recent.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
        case day
    }
}

extension XContracts3.Tweets.Counts.Recent.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Counts.Recent.Reply.GetHeaders {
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
