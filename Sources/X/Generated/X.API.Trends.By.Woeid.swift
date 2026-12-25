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

extension X.API.Trends.By {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Woeid: Woeid.Interface, Sendable {
        public protocol Interface {
            func get(woeid: Int64, _ query: X.API.Trends.By.Woeid.Request.GetQuery) async throws(X.Failure) -> X.GetTrendsByWoeidResponse
        }
    }
}

extension X.API.Trends.By.Woeid: HTTP.Interface {}

extension X.API.Trends.By.Woeid.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/trends/by/woeid"
        \.woeid
        HTTP.Query.form(X.API.Trends.By.Woeid.Request.GetQuery.self)
    }
}

extension X.API.Trends.By.Woeid {
    public enum Request {}
}

extension X.API.Trends.By.Woeid.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxTrends: Int64?
        @Named("trend.fields")
        public var trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>?

        public init(maxTrends: Int64? = nil, trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil) {
            self.maxTrends = maxTrends
            self.trendFields = trendFields
        }
    }
}

extension X.API.Trends.By.Woeid.Request.GetQuery {
    public enum TrendFields: String, Hashable, Sendable, Form.Coded {
        case trendName = "trend_name"
        case tweetCount = "tweet_count"
    }
}
