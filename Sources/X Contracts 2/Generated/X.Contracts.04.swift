public import Byte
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

extension XContracts2.Compliance.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func replace(
                id: String,
                _ query: XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery,
                _ request: [Byte]
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders, X.UploadComplianceJobSubmissionResponse>
        }
    }
}

extension XContracts2.Compliance.Jobs.Upload: HTTP.Interface {}

extension XContracts2.Compliance.Jobs.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/compliance/jobs"
        \.id
        "upload"
        HTTP.Query.form(XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UploadComplianceJobSubmissionResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UploadComplianceJobSubmissionResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Compliance.Jobs.Upload {
    public enum Request {}
}

extension XContracts2.Compliance.Jobs.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery.ComplianceJobFields>?

        public init(token: String, complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery.ComplianceJobFields>? = nil) {
            self.token = token
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension XContracts2.Compliance.Jobs.Upload {
    public enum Reply {}
}

extension XContracts2.Compliance.Jobs.Upload.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery.ComplianceJobFields {
    public var description: String { rawValue }
}

extension XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery {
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

extension XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders {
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
