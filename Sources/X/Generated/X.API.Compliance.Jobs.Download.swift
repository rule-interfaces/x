public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension X.API.Compliance.Jobs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Compliance.Jobs.Download.Request.GetQuery) async throws(X.Failure) -> [Byte]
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

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, X.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: X.Failure.refusal)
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
