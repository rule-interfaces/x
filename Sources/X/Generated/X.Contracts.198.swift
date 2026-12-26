public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users {
    public struct PersonalizedTrends: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users {
    public var personalizedTrends: X.Path.Users.PersonalizedTrends { .init(contract: contract) }
}

extension X.Path.Users.PersonalizedTrends {
    public func get(
        personalizedTrendFields: X.Joined<XContracts3.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>? = nil
    ) async throws(X.Failure) -> X.GetTrendsPersonalizedTrendsResponse {
        try await self.contract.users.personalizedTrends.get(XContracts3.Users.PersonalizedTrends.Request.GetQuery(personalizedTrendFields: personalizedTrendFields)).body
    }

    public func getReply(
        personalizedTrendFields: X.Joined<XContracts3.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PersonalizedTrends.Reply.GetHeaders, X.GetTrendsPersonalizedTrendsResponse> {
        try await self.contract.users.personalizedTrends.get(XContracts3.Users.PersonalizedTrends.Request.GetQuery(personalizedTrendFields: personalizedTrendFields))
    }
}
