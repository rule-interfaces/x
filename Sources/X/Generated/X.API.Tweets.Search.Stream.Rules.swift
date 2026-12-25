public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Tweets.Search.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var counts: X.API.Tweets.Search.Stream.Rules.Counts { get }
            func get(_ query: X.API.Tweets.Search.Stream.Rules.Request.GetQuery) async throws(X.Failure) -> X.GetRulesResponse
            func create(_ query: X.API.Tweets.Search.Stream.Rules.Request.CreateQuery, _ request: X.API.Tweets.Search.Stream.Rules.Request.Create) async throws(X.Failure) -> X.UpdateRulesResponse
        }
    }
}

extension X.API.Tweets.Search.Stream.Rules: HTTP.Interface {}

extension X.API.Tweets.Search.Stream.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/search/stream/rules"
        HTTP.Query.form(X.API.Tweets.Search.Stream.Rules.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Search.Stream.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets/search/stream/rules"
        HTTP.Query.form(X.API.Tweets.Search.Stream.Rules.Request.CreateQuery.self)
        HTTP.Body.json(X.API.Tweets.Search.Stream.Rules.Request.Create.self)
    }
}

extension X.API.Tweets.Search.Stream.Rules {
    public enum Request {}
}

extension X.API.Tweets.Search.Stream.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>?
        public var maxResults: Int64?
        public var paginationToken: String?

        public init(ids: X.Joined<String>? = nil, maxResults: Int64? = nil, paginationToken: String? = nil) {
            self.ids = ids
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var deleteAll: Bool?

        public init(dryRun: Bool? = nil, deleteAll: Bool? = nil) {
            self.dryRun = dryRun
            self.deleteAll = deleteAll
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var add: [X.UpdateRulesAdd]?
        public var delete: X.UpdateRulesDelete?

        public init(add: [X.UpdateRulesAdd]? = nil, delete: X.UpdateRulesDelete? = nil) {
            self.add = add
            self.delete = delete
        }
    }
}
