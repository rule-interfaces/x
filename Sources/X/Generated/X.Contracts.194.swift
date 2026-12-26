public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Compliance {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users.Compliance {
    public var stream: X.Path.Users.Compliance.Stream { .init(contract: contract) }
}

extension X.Path.Users.Compliance.Stream {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamUsersComplianceResponse {
        try await self.contract.users.compliance.stream.get(
            XContracts3.Users.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
        ).body
    }

    public func getReply(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Compliance.Stream.Reply.GetHeaders, X.StreamUsersComplianceResponse> {
        try await self.contract.users.compliance.stream.get(
            XContracts3.Users.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
        )
    }
}
