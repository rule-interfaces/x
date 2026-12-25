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

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalizedTrends: PersonalizedTrends.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Users.PersonalizedTrends.Request.GetQuery) async throws(X.Failure) -> X.GetTrendsPersonalizedTrendsResponse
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

extension X.API.Users.PersonalizedTrends.Request.GetQuery {
    public enum PersonalizedTrendFields: String, Hashable, Sendable, Form.Coded {
        case category
        case postCount = "post_count"
        case trendName = "trend_name"
        case trendingSince = "trending_since"
    }
}
