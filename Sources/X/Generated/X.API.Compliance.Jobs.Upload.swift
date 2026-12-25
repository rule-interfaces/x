public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Compliance.Jobs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func replace(id: String, _ query: X.API.Compliance.Jobs.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(X.Failure) -> X.UploadComplianceJobSubmissionResponse
        }
    }
}

extension X.API.Compliance.Jobs.Upload: HTTP.Interface {}

extension X.API.Compliance.Jobs.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/compliance/jobs"
        \.id
        "upload"
        HTTP.Query.form(X.API.Compliance.Jobs.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension X.API.Compliance.Jobs.Upload {
    public enum Request {}
}

extension X.API.Compliance.Jobs.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        @Named("compliance_job.fields")
        public var complianceJobFields: X.Joined<X.API.Compliance.Jobs.Upload.Request.ReplaceQuery.ComplianceJobFields>?

        public init(token: String, complianceJobFields: X.Joined<X.API.Compliance.Jobs.Upload.Request.ReplaceQuery.ComplianceJobFields>? = nil) {
            self.token = token
            self.complianceJobFields = complianceJobFields
        }
    }
}

extension X.API.Compliance.Jobs.Upload.Request.ReplaceQuery {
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
