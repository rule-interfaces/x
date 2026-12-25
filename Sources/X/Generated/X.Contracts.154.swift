import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalizedTrends: PersonalizedTrends.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: X.API.Users.PersonalizedTrends.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PersonalizedTrends.Reply.GetHeaders, X.GetTrendsPersonalizedTrendsResponse>
        }
    }
}

extension X.API.Users.PersonalizedTrends: HTTP.Interface {}

extension X.API.Users.PersonalizedTrends.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users/personalized_trends"
        HTTP.Query.form(X.API.Users.PersonalizedTrends.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.PersonalizedTrends.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetTrendsPersonalizedTrendsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.PersonalizedTrends.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetTrendsPersonalizedTrendsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.PersonalizedTrends {
    public enum Request {}
}

extension X.API.Users.PersonalizedTrends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("personalized_trend.fields")
        public var personalizedTrendFields: X.Joined<X.API.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>?

        public init(personalizedTrendFields: X.Joined<X.API.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>? = nil) {
            self.personalizedTrendFields = personalizedTrendFields
        }
    }
}

extension X.API.Users.PersonalizedTrends {
    public enum Reply {}
}

extension X.API.Users.PersonalizedTrends.Reply {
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

extension X.API.Users.PersonalizedTrends.Request.GetQuery {
    public enum PersonalizedTrendFields: String, Hashable, Sendable, Form.Coded {
        case category
        case postCount = "post_count"
        case trendName = "trend_name"
        case trendingSince = "trending_since"
    }
}
