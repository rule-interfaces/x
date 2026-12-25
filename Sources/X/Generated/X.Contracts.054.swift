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

extension X.API.Communities {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Communities.Search.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Communities.Search.Reply.GetHeaders, X.SearchCommunitiesResponse>
        }
    }
}

extension X.API.Communities.Search: HTTP.Interface {}

extension X.API.Communities.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/communities/search"
        HTTP.Query.form(X.API.Communities.Search.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Communities.Search.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchCommunitiesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Communities.Search.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchCommunitiesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Communities.Search {
    public enum Request {}
}

extension X.API.Communities.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var maxResults: Int64?
        public var nextToken: String?
        public var paginationToken: String?
        @Named("community.fields")
        public var communityFields: X.Joined<X.API.Communities.Search.Request.GetQuery.CommunityFields>?

        public init(
            query: String,
            maxResults: Int64? = nil,
            nextToken: String? = nil,
            paginationToken: String? = nil,
            communityFields: X.Joined<X.API.Communities.Search.Request.GetQuery.CommunityFields>? = nil
        ) {
            self.query = query
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.paginationToken = paginationToken
            self.communityFields = communityFields
        }
    }
}

extension X.API.Communities.Search {
    public enum Reply {}
}

extension X.API.Communities.Search.Reply {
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

extension X.API.Communities.Search.Request.GetQuery {
    public enum CommunityFields: String, Hashable, Sendable, Form.Coded {
        case access
        case createdAt = "created_at"
        case description
        case id
        case joinPolicy = "join_policy"
        case memberCount = "member_count"
        case name
    }
}
