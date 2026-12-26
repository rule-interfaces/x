public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets {
    public struct Analytics: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets {
    public var analytics: X.Path.Tweets.Analytics { .init(contract: contract) }
}

extension X.Path.Tweets.Analytics {
    public func get(
        ids: X.Joined<String>,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: XContracts3.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
        analyticsFields: X.Joined<XContracts3.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsAnalyticsResponse {
        try await self.contract.tweets.analytics.get(
            XContracts3.Tweets.Analytics.Request.GetQuery(ids: ids, startTime: startTime, endTime: endTime, granularity: granularity, analyticsFields: analyticsFields)
        ).body
    }

    public func getReply(
        ids: X.Joined<String>,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: XContracts3.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
        analyticsFields: X.Joined<XContracts3.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Analytics.Reply.GetHeaders, X.GetPostsAnalyticsResponse> {
        try await self.contract.tweets.analytics.get(
            XContracts3.Tweets.Analytics.Request.GetQuery(ids: ids, startTime: startTime, endTime: endTime, granularity: granularity, analyticsFields: analyticsFields)
        )
    }
}
