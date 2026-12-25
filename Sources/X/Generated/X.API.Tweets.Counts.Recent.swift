import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Tweets.Counts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recent: Recent.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Tweets.Counts.Recent.Request.GetQuery) async throws(X.Failure) -> X.GetPostsCountsRecentResponse
        }
    }
}

extension X.API.Tweets.Counts.Recent: HTTP.Interface {}

extension X.API.Tweets.Counts.Recent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/counts/recent"
        HTTP.Query.form(X.API.Tweets.Counts.Recent.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Counts.Recent {
    public enum Request {}
}

extension X.API.Tweets.Counts.Recent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var startTime: String?
        public var endTime: String?
        public var sinceId: String?
        public var untilId: String?
        public var nextToken: String?
        public var paginationToken: String?
        public var granularity: X.API.Tweets.Counts.Recent.Request.GetQuery.Granularity?
        @Named("search_count.fields")
        public var searchCountFields: String?

        public init(
            query: String,
            startTime: String? = nil,
            endTime: String? = nil,
            sinceId: String? = nil,
            untilId: String? = nil,
            nextToken: String? = nil,
            paginationToken: String? = nil,
            granularity: X.API.Tweets.Counts.Recent.Request.GetQuery.Granularity? = nil,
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

extension X.API.Tweets.Counts.Recent.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded {
        case minute
        case hour
        case day
    }
}
