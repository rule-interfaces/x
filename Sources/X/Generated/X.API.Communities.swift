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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Communities: Communities.Interface, Sendable {
        public protocol Interface {
            var search: X.API.Communities.Search { get }
            func get(id: String, _ query: X.API.Communities.Request.GetQuery) async throws(X.Failure) -> X.GetCommunitiesByIdResponse
        }
    }
}

extension X.API.Communities: HTTP.Interface {}

extension X.API.Communities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/communities"
        \.id
        HTTP.Query.form(X.API.Communities.Request.GetQuery.self)
    }
}

extension X.API.Communities {
    public enum Request {}
}

extension X.API.Communities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("community.fields")
        public var communityFields: X.Joined<X.API.Communities.Request.GetQuery.CommunityFields>?

        public init(communityFields: X.Joined<X.API.Communities.Request.GetQuery.CommunityFields>? = nil) {
            self.communityFields = communityFields
        }
    }
}

extension X.API.Communities.Request.GetQuery {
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
