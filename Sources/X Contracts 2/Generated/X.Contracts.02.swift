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

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Communities: Communities.Interface, Sendable {
        public protocol Interface {
            var search: XContracts2.Communities.Search { get }
            func get(
                id: String,
                _ query: XContracts2.Communities.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Communities.Reply.GetHeaders, X.GetCommunitiesByIdResponse>
        }
    }
}

extension XContracts2.Communities: HTTP.Interface {}

extension XContracts2.Communities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/communities"
        \.id
        HTTP.Query.form(XContracts2.Communities.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Communities.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetCommunitiesByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Communities.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetCommunitiesByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Communities {
    public enum Request {}
}

extension XContracts2.Communities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("community.fields")
        public var communityFields: X.Joined<XContracts2.Communities.Request.GetQuery.CommunityFields>?

        public init(communityFields: X.Joined<XContracts2.Communities.Request.GetQuery.CommunityFields>? = nil) {
            self.communityFields = communityFields
        }
    }
}

extension XContracts2.Communities {
    public enum Reply {}
}

extension XContracts2.Communities.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Communities.Request.GetQuery.CommunityFields {
    public var description: String { rawValue }
}

extension XContracts2.Communities.Request.GetQuery {
    public enum CommunityFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case access
        case createdAt = "created_at"
        case description
        case id
        case joinPolicy = "join_policy"
        case memberCount = "member_count"
        case name
    }
}

extension XContracts2.Communities.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Communities.Reply.GetHeaders {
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
