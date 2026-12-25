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

extension X.API.Trends {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Trends.Locations.Request.GetQuery) async throws(X.Failure) -> X.GetTrendsLocationsResponse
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
