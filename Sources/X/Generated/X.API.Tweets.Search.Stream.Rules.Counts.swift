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

extension X.API.Tweets.Search.Stream.Rules {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Tweets.Search.Stream.Rules.Counts.Request.GetQuery) async throws(X.Failure) -> X.GetRuleCountsResponse
        }
    }
}

extension X.API.Tweets.Search.Stream.Rules.Counts: HTTP.Interface {}

extension X.API.Tweets.Search.Stream.Rules.Counts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/search/stream/rules/counts"
        HTTP.Query.form(X.API.Tweets.Search.Stream.Rules.Counts.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Search.Stream.Rules.Counts {
    public enum Request {}
}

extension X.API.Tweets.Search.Stream.Rules.Counts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("rules_count.fields")
        public var rulesCountFields: String?

        public init(rulesCountFields: String? = nil) {
            self.rulesCountFields = rulesCountFields
        }
    }
}
