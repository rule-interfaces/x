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

extension X.API.Compliance {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var download: X.API.Compliance.Jobs.Download { get }
            var upload: X.API.Compliance.Jobs.Upload { get }
            func get(_ query: X.API.Compliance.Jobs.Request.GetQueryQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.GetQueryHeaders, X.GetComplianceJobsResponse>
            func create(
                _ query: X.API.Compliance.Jobs.Request.CreateQuery,
                _ request: X.API.Compliance.Jobs.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.CreateHeaders, X.CreateComplianceJobsResponse>
            func get(
                id: String,
                _ query: X.API.Compliance.Jobs.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.GetIdHeaders, X.GetComplianceJobsByIdResponse>
            func delete(
                id: String,
                _ query: X.API.Compliance.Jobs.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.DeleteHeaders, X.DeleteComplianceJobsByIdResponse>
        }
    }
}

extension X.API.Compliance.Jobs: HTTP.Interface {}

extension X.API.Compliance.Jobs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/compliance/jobs"
        HTTP.Query.form(X.API.Compliance.Jobs.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Compliance.Jobs.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetComplianceJobsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Compliance.Jobs.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetComplianceJobsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Compliance.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/compliance/jobs"
        HTTP.Query.form(X.API.Compliance.Jobs.Request.CreateQuery.self)
        HTTP.Body.json(X.API.Compliance.Jobs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Compliance.Jobs.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateComplianceJobsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Compliance.Jobs.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateComplianceJobsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Compliance.Jobs.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/compliance/jobs"
        \.id
        HTTP.Query.form(X.API.Compliance.Jobs.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Compliance.Jobs.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetComplianceJobsByIdResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Compliance.Jobs.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetComplianceJobsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Compliance.Jobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/compliance/jobs"
        \.id
        HTTP.Query.form(X.API.Compliance.Jobs.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Compliance.Jobs.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteComplianceJobsByIdResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Compliance.Jobs.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteComplianceJobsByIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Compliance.Jobs {
    public enum Request {}
}

extension X.API.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var type: X.API.Compliance.Jobs.Request.GetQueryQuery.TypeValue
        public var status: X.API.Compliance.Jobs.Request.GetQueryQuery.Status?
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetQueryQuery.ComplianceJobFields>?

        public init(
            type: X.API.Compliance.Jobs.Request.GetQueryQuery.TypeValue,
            status: X.API.Compliance.Jobs.Request.GetQueryQuery.Status? = nil,
            complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetQueryQuery.ComplianceJobFields>? = nil
        ) {
            self.type = type
            self.status = status
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.CreateQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.CreateQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: X.API.Compliance.Jobs.Request.Create.TypeValue
        public var name: String?
        public var resumable: Bool?

        public init(type: X.API.Compliance.Jobs.Request.Create.TypeValue, name: String? = nil, resumable: Bool? = nil) {
            self.type = type
            self.name = name
            self.resumable = resumable
        }
    }
}

extension X.API.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>?

        public init(complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil) {
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs {
    public enum Reply {}
}

extension X.API.Compliance.Jobs.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Compliance.Jobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Compliance.Jobs.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Compliance.Jobs.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Compliance.Jobs.Request.GetQueryQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded {
        case tweets
        case users
    }
}

extension X.API.Compliance.Jobs.Request.GetQueryQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case created
        case inProgress = "in_progress"
        case failed
        case complete
    }
}

extension X.API.Compliance.Jobs.Request.GetQueryQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Compliance.Jobs.Request.CreateQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Compliance.Jobs.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case tweets
        case users
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "tweets": .tweets
                case "users": .users
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .tweets: "tweets"
            case .users: "users"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Compliance.Jobs.Request.GetIdQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Compliance.Jobs.Request.DeleteQuery {
    public enum ComplianceJobFields: String, Hashable, Sendable, Form.Coded {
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
