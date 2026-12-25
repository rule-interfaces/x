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

extension X.API.Usage {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tweets: Tweets.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Usage.Tweets.Request.GetQuery) async throws(X.Failure) -> X.GetUsageResponse
        }
    }
}

extension X.API.Usage.Tweets: HTTP.Interface {}

extension X.API.Usage.Tweets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/usage/tweets"
        HTTP.Query.form(X.API.Usage.Tweets.Request.GetQuery.self)
    }
}

extension X.API.Usage.Tweets {
    public enum Request {}
}

extension X.API.Usage.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var days: Int64?
        @Named("usage.fields")
        public var usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>?

        public init(days: Int64? = nil, usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>? = nil) {
            self.days = days
            self.usageFields = usageFields
        }
    }
}

extension X.API.Usage.Tweets.Request.GetQuery {
    public enum UsageFields: String, Hashable, Sendable, Form.Coded {
        case capResetDay = "cap_reset_day"
        case dailyClientAppUsage = "daily_client_app_usage"
        case dailyProjectUsage = "daily_project_usage"
        case projectCap = "project_cap"
        case projectId = "project_id"
        case projectUsage = "project_usage"
    }
}
