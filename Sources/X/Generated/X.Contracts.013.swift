public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Activity {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Activity {
    public var stream: X.Path.Activity.Stream { .init(contract: contract) }
}

extension X.Path.Activity.Stream {
    public func get(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.ActivityStreamResponse {
        try await self.contract.activity.stream.get(XContracts1.Activity.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)).body
    }

    public func getReply(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Stream.Reply.GetHeaders, X.ActivityStreamResponse> {
        try await self.contract.activity.stream.get(XContracts1.Activity.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
    }
}
