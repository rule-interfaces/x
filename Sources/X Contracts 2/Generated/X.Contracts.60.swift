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
public import X_Types
public import X_Types_1

extension XContracts2.Trends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts2.Trends.Locations.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Trends.Locations.Reply.GetHeaders, X.GetTrendsLocationsResponse>
        }
    }
}

extension XContracts2.Trends.Locations: HTTP.Interface {}

extension XContracts2.Trends.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/trends/locations"
        HTTP.Query.form(XContracts2.Trends.Locations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Trends.Locations.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetTrendsLocationsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Trends.Locations.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetTrendsLocationsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Trends.Locations {
    public enum Request {}
}

extension XContracts2.Trends.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("trend_location.fields")
        public var trendLocationFields: X.Joined<XContracts2.Trends.Locations.Request.GetQuery.TrendLocationFields>?

        public init(trendLocationFields: X.Joined<XContracts2.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil) {
            self.trendLocationFields = trendLocationFields
        }
    }
}

extension XContracts2.Trends.Locations {
    public enum Reply {}
}

extension XContracts2.Trends.Locations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Trends.Locations.Request.GetQuery.TrendLocationFields {
    public var description: String { rawValue }
}

extension XContracts2.Trends.Locations.Request.GetQuery {
    public enum TrendLocationFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case country
        case countryCode = "country_code"
        case name
        case parentId = "parent_id"
        case placeType = "place_type"
        case woeid
    }
}

extension XContracts2.Trends.Locations.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Trends.Locations.Reply.GetHeaders {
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
