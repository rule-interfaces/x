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

extension X.API.Trends {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Trends.Locations.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Trends.Locations.Reply.GetHeaders, X.GetTrendsLocationsResponse>
        }
    }
}

extension X.API.Trends.Locations: HTTP.Interface {}

extension X.API.Trends.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/trends/locations"
        HTTP.Query.form(X.API.Trends.Locations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Trends.Locations.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetTrendsLocationsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Trends.Locations.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetTrendsLocationsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Trends.Locations {
    public enum Request {}
}

extension X.API.Trends.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("trend_location.fields")
        public var trendLocationFields: X.Joined<X.API.Trends.Locations.Request.GetQuery.TrendLocationFields>?

        public init(trendLocationFields: X.Joined<X.API.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil) {
            self.trendLocationFields = trendLocationFields
        }
    }
}

extension X.API.Trends.Locations {
    public enum Reply {}
}

extension X.API.Trends.Locations.Reply {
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

extension X.API.Trends.Locations.Request.GetQuery {
    public enum TrendLocationFields: String, Hashable, Sendable, Form.Coded {
        case country
        case countryCode = "country_code"
        case name
        case parentId = "parent_id"
        case placeType = "place_type"
        case woeid
    }
}
