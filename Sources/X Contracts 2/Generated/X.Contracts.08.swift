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
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            var all: XContracts2.Connections.All { get }
            func get(_ query: XContracts2.Connections.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.GetHeaders, X.GetConnectionHistoryResponse>
            func delete(
                _ request: XContracts2.Connections.Request.DeleteRequest
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.DeleteRequestHeaders, X.DeleteConnectionsByUuidsResponse>
            func delete(endpointId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.DeleteEndpointIdHeaders, X.DeleteConnectionsByEndpointResponse>
        }
    }
}

extension XContracts2.Connections: HTTP.Interface {}

extension XContracts2.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/connections"
        HTTP.Query.form(XContracts2.Connections.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Connections.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetConnectionHistoryResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Connections.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetConnectionHistoryResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Connections.DeleteRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/connections"
        HTTP.Body.json(XContracts2.Connections.Request.DeleteRequest.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Connections.Reply.DeleteRequestHeaders>, HTTP.Reply.JSON<X.DeleteConnectionsByUuidsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Connections.Reply.DeleteRequestHeaders.self), HTTP.Reply.JSON(X.DeleteConnectionsByUuidsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Connections.DeleteEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/connections"
        \.endpointId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Connections.Reply.DeleteEndpointIdHeaders>, HTTP.Reply.JSON<X.DeleteConnectionsByEndpointResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Connections.Reply.DeleteEndpointIdHeaders.self), HTTP.Reply.JSON(X.DeleteConnectionsByEndpointResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Connections {
    public enum Request {}
}

extension XContracts2.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: XContracts2.Connections.Request.GetQuery.Status?
        public var endpoints: X.Joined<XContracts2.Connections.Request.GetQuery.Endpoints>?
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("connection.fields")
        public var connectionFields: X.Joined<XContracts2.Connections.Request.GetQuery.ConnectionFields>?

        public init(
            status: XContracts2.Connections.Request.GetQuery.Status? = nil,
            endpoints: X.Joined<XContracts2.Connections.Request.GetQuery.Endpoints>? = nil,
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            connectionFields: X.Joined<XContracts2.Connections.Request.GetQuery.ConnectionFields>? = nil
        ) {
            self.status = status
            self.endpoints = endpoints
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.connectionFields = connectionFields
        }
    }
}

extension XContracts2.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        public var uuids: [String]

        public init(uuids: [String]) {
            self.uuids = uuids
        }
    }
}

extension XContracts2.Connections {
    public enum Reply {}
}

extension XContracts2.Connections.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Connections.Reply {
    public struct DeleteRequestHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Connections.Reply {
    public struct DeleteEndpointIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Connections.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension XContracts2.Connections.Request.GetQuery.Endpoints {
    public var description: String { rawValue }
}

extension XContracts2.Connections.Request.GetQuery.ConnectionFields {
    public var description: String { rawValue }
}

extension XContracts2.Connections.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case all
    }
}

extension XContracts2.Connections.Request.GetQuery {
    public enum Endpoints: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case filteredStream = "filtered_stream"
        case sampleStream = "sample_stream"
        case sample10Stream = "sample10_stream"
        case firehoseStream = "firehose_stream"
        case tweetsComplianceStream = "tweets_compliance_stream"
        case usersComplianceStream = "users_compliance_stream"
        case tweetLabelStream = "tweet_label_stream"
        case firehoseStreamLangEn = "firehose_stream_lang_en"
        case firehoseStreamLangJa = "firehose_stream_lang_ja"
        case firehoseStreamLangKo = "firehose_stream_lang_ko"
        case firehoseStreamLangPt = "firehose_stream_lang_pt"
        case likesFirehoseStream = "likes_firehose_stream"
        case likesSample10Stream = "likes_sample10_stream"
        case likesComplianceStream = "likes_compliance_stream"
    }
}

extension XContracts2.Connections.Request.GetQuery {
    public enum ConnectionFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clientIp = "client_ip"
        case connectedAt = "connected_at"
        case disconnectReason = "disconnect_reason"
        case disconnectedAt = "disconnected_at"
        case endpointName = "endpoint_name"
        case id
    }
}

extension XContracts2.Connections.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Connections.Reply.GetHeaders {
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

extension XContracts2.Connections.Reply.DeleteRequestHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Connections.Reply.DeleteRequestHeaders {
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

extension XContracts2.Connections.Reply.DeleteEndpointIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Connections.Reply.DeleteEndpointIdHeaders {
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
