public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension X.API.Compliance.Jobs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Compliance.Jobs.Download.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Download.Reply.GetHeaders, [Byte]>
        }
    }
}

extension X.API.Compliance.Jobs.Download: HTTP.Interface {}

extension X.API.Compliance.Jobs.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/compliance/jobs"
        \.id
        "download"
        HTTP.Query.form(X.API.Compliance.Jobs.Download.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Compliance.Jobs.Download.Reply.GetHeaders>, HTTP.Reply.Octets>, X.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Compliance.Jobs.Download.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: X.Failure.refusal)
    }
}

extension X.API.Compliance.Jobs.Download {
    public enum Request {}
}

extension X.API.Compliance.Jobs.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>?

        public init(token: String, complianceJobFields: X.Joined<X.API.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>? = nil) {
            self.token = token
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs.Download {
    public enum Reply {}
}

extension X.API.Compliance.Jobs.Download.Reply {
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

extension X.API.Compliance.Jobs.Download.Request.GetQuery {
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
