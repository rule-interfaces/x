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

extension X.API.Communities {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Communities.Search.Request.GetQuery) async throws(X.Failure) -> X.SearchCommunitiesResponse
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
