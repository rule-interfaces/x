public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Likes.Compliance {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes.Compliance {
    public var stream: X.Path.Likes.Compliance.Stream { .init(contract: contract) }
}

extension X.Path.Likes.Compliance.Stream {
    public func get(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamLikesComplianceResponse {
        try await self.contract.likes.compliance.stream.get(XContracts2.Likes.Compliance.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)).body
    }

    public func getReply(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Likes.Compliance.Stream.Reply.GetHeaders, X.StreamLikesComplianceResponse> {
        try await self.contract.likes.compliance.stream.get(XContracts2.Likes.Compliance.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
    }
}
