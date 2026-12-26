public import Byte
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Compliance.Jobs.Item {
    public struct Upload: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Compliance.Jobs.Item {
    public var upload: X.Path.Compliance.Jobs.Item.Upload { .init(contract: contract, id: id) }
}

extension X.Path.Compliance.Jobs.Item.Upload {
    public func replace(_ query: XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(X.Failure) -> X.UploadComplianceJobSubmissionResponse {
        try await self.contract.compliance.jobs.upload.replace(id: self.id, query, request).body
    }

    public func replaceReply(
        _ query: XContracts2.Compliance.Jobs.Upload.Request.ReplaceQuery,
        _ request: [Byte]
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Upload.Reply.ReplaceHeaders, X.UploadComplianceJobSubmissionResponse> {
        try await self.contract.compliance.jobs.upload.replace(id: self.id, query, request)
    }
}
