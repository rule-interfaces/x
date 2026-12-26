public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Label {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Label {
    public var stream: X.Path.Tweets.Label.Stream { .init(contract: contract) }
}

extension X.Path.Tweets.Label.Stream {
    public func get(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamLabelsComplianceResponse {
        try await self.contract.tweets.label.stream.get(XContracts3.Tweets.Label.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)).body
    }

    public func getReply(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Label.Stream.Reply.GetHeaders, X.StreamLabelsComplianceResponse> {
        try await self.contract.tweets.label.stream.get(XContracts3.Tweets.Label.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
    }
}
