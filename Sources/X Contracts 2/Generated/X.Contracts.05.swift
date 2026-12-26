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

extension XContracts2.Compliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var download: XContracts2.Compliance.Jobs.Download { get }
            var upload: XContracts2.Compliance.Jobs.Upload { get }
            func get(
                _ query: XContracts2.Compliance.Jobs.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.GetQueryHeaders, X.GetComplianceJobsResponse>
            func create(
                _ query: XContracts2.Compliance.Jobs.Request.CreateQuery,
                _ request: XContracts2.Compliance.Jobs.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.CreateHeaders, X.CreateComplianceJobsResponse>
            func get(
                id: String,
                _ query: XContracts2.Compliance.Jobs.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.GetIdHeaders, X.GetComplianceJobsByIdResponse>
            func delete(
                id: String,
                _ query: XContracts2.Compliance.Jobs.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.DeleteHeaders, X.DeleteComplianceJobsByIdResponse>
        }
    }
}

extension XContracts2.Compliance.Jobs: HTTP.Interface {}

extension XContracts2.Compliance.Jobs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/compliance/jobs"
        HTTP.Query.form(XContracts2.Compliance.Jobs.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Compliance.Jobs.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetComplianceJobsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Compliance.Jobs.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetComplianceJobsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Compliance.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/compliance/jobs"
        HTTP.Query.form(XContracts2.Compliance.Jobs.Request.CreateQuery.self)
        HTTP.Body.json(XContracts2.Compliance.Jobs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Compliance.Jobs.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateComplianceJobsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Compliance.Jobs.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateComplianceJobsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Compliance.Jobs.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/compliance/jobs"
        \.id
        HTTP.Query.form(XContracts2.Compliance.Jobs.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Compliance.Jobs.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetComplianceJobsByIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Compliance.Jobs.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetComplianceJobsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Compliance.Jobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/compliance/jobs"
        \.id
        HTTP.Query.form(XContracts2.Compliance.Jobs.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Compliance.Jobs.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteComplianceJobsByIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Compliance.Jobs.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteComplianceJobsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Compliance.Jobs {
    public enum Request {}
}

extension XContracts2.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: XContracts2.Compliance.Jobs.Request.GetQuery.TypeValue
        public var status: XContracts2.Compliance.Jobs.Request.GetQuery.Status?
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetQuery.ComplianceJobFields>?

        public init(
            type: XContracts2.Compliance.Jobs.Request.GetQuery.TypeValue,
            status: XContracts2.Compliance.Jobs.Request.GetQuery.Status? = nil,
            complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetQuery.ComplianceJobFields>? = nil
        ) {
            self.type = type
            self.status = status
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension XContracts2.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.CreateQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.CreateQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension XContracts2.Compliance.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: XContracts2.Compliance.Jobs.Request.Create.TypeValue
        public var name: String?
        public var resumable: Bool?

        public init(type: XContracts2.Compliance.Jobs.Request.Create.TypeValue, name: String? = nil, resumable: Bool? = nil) {
            self.type = type
            self.name = name
            self.resumable = resumable
        }
    }
}

extension XContracts2.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension XContracts2.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension XContracts2.Compliance.Jobs {
    public enum Reply {}
}

extension XContracts2.Compliance.Jobs.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Compliance.Jobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Compliance.Jobs.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Compliance.Jobs.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery.ComplianceJobFields {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tweets
        case users
    }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case inProgress = "in_progress"
        case failed
        case complete
    }
}

extension XContracts2.Compliance.Jobs.Request.GetQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case downloadExpiresAt = "download_expires_at"
        case downloadUrl = "download_url"
        case id
        case name
        case resumable
        case status
        case type
        case uploadExpiresAt = "upload_expires_at"
        case uploadUrl = "upload_url"
    }
}

extension XContracts2.Compliance.Jobs.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Compliance.Jobs.Reply.GetQueryHeaders {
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

extension XContracts2.Compliance.Jobs.Request.CreateQuery.ComplianceJobFields {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.CreateQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case downloadExpiresAt = "download_expires_at"
        case downloadUrl = "download_url"
        case id
        case name
        case resumable
        case status
        case type
        case uploadExpiresAt = "upload_expires_at"
        case uploadUrl = "upload_url"
    }
}

extension XContracts2.Compliance.Jobs.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tweets": .tweets
            case "users": .users
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tweets: "tweets"
        case .users: "users"
        case .other(let value): value
        }
    }
}

extension XContracts2.Compliance.Jobs.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tweets
        case users
        case other(String)
    }
}

extension XContracts2.Compliance.Jobs.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Compliance.Jobs.Reply.CreateHeaders {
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

extension XContracts2.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.GetIdQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case downloadExpiresAt = "download_expires_at"
        case downloadUrl = "download_url"
        case id
        case name
        case resumable
        case status
        case type
        case uploadExpiresAt = "upload_expires_at"
        case uploadUrl = "upload_url"
    }
}

extension XContracts2.Compliance.Jobs.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Compliance.Jobs.Reply.GetIdHeaders {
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

extension XContracts2.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Request.DeleteQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case downloadExpiresAt = "download_expires_at"
        case downloadUrl = "download_url"
        case id
        case name
        case resumable
        case status
        case type
        case uploadExpiresAt = "upload_expires_at"
        case uploadUrl = "upload_url"
    }
}

extension XContracts2.Compliance.Jobs.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Compliance.Jobs.Reply.DeleteHeaders {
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
