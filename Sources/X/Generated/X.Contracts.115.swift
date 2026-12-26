public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct Analytics: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media {
    public var analytics: X.Path.Media.Analytics { .init(contract: contract) }
}

extension X.Path.Media.Analytics {
    public func get(
        mediaKeys: X.Joined<String>,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: XContracts2.Media.Analytics.Request.GetQuery.Granularity? = nil,
        mediaAnalyticsFields: X.Joined<XContracts2.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>? = nil
    ) async throws(X.Failure) -> X.GetMediaAnalyticsResponse {
        try await self.contract.media.analytics.get(
            XContracts2.Media.Analytics.Request.GetQuery(mediaKeys: mediaKeys, startTime: startTime, endTime: endTime, granularity: granularity, mediaAnalyticsFields: mediaAnalyticsFields)
        ).body
    }

    public func getReply(
        mediaKeys: X.Joined<String>,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: XContracts2.Media.Analytics.Request.GetQuery.Granularity? = nil,
        mediaAnalyticsFields: X.Joined<XContracts2.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Analytics.Reply.GetHeaders, X.GetMediaAnalyticsResponse> {
        try await self.contract.media.analytics.get(
            XContracts2.Media.Analytics.Request.GetQuery(mediaKeys: mediaKeys, startTime: startTime, endTime: endTime, granularity: granularity, mediaAnalyticsFields: mediaAnalyticsFields)
        )
    }
}
