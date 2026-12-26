public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Compliance.Jobs {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Compliance.Jobs {
    public func callAsFunction(_ id: String) -> X.Path.Compliance.Jobs.Item { .init(contract: contract, id: id) }
}

extension X.Path.Compliance.Jobs.Item {
    public func get(complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> X.GetComplianceJobsByIdResponse {
        try await self.contract.compliance.jobs.get(id: self.id, XContracts2.Compliance.Jobs.Request.GetIdQuery(complianceJobFields: complianceJobFields)).body
    }

    public func delete(complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> X.DeleteComplianceJobsByIdResponse {
        try await self.contract.compliance.jobs.delete(id: self.id, XContracts2.Compliance.Jobs.Request.DeleteQuery(complianceJobFields: complianceJobFields)).body
    }

    public func getReply(
        complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.GetIdHeaders, X.GetComplianceJobsByIdResponse> {
        try await self.contract.compliance.jobs.get(id: self.id, XContracts2.Compliance.Jobs.Request.GetIdQuery(complianceJobFields: complianceJobFields))
    }

    public func deleteReply(
        complianceJobFields: X.Joined<XContracts2.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Compliance.Jobs.Reply.DeleteHeaders, X.DeleteComplianceJobsByIdResponse> {
        try await self.contract.compliance.jobs.delete(id: self.id, XContracts2.Compliance.Jobs.Request.DeleteQuery(complianceJobFields: complianceJobFields))
    }
}
