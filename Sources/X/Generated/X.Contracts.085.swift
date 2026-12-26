public import Byte
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Compliance.Jobs.Item {
    public struct Download: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Compliance.Jobs.Item {
    public var download: X.Path.Compliance.Jobs.Item.Download { .init(contract: contract, id: id) }
}

extension X.Path.Compliance.Jobs.Item.Download {
    public func get(token: String, complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> [Byte] {
        try await self.contract.compliance.jobs.download.get(id: self.id, XContracts2.Compliance.Jobs.Download.Request.GetQuery(token: token, complianceJobFields: complianceJobFields)).body
    }

    public func getReply(
        token: String,
        complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Download.Reply.GetHeaders, [Byte]> {
        try await self.contract.compliance.jobs.download.get(id: self.id, XContracts2.Compliance.Jobs.Download.Request.GetQuery(token: token, complianceJobFields: complianceJobFields))
    }
}
