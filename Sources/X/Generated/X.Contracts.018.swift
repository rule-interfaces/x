public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Bots: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var bots: X.Path.Bots { .init(contract: contract) }
}

extension X.Path.Bots {
    public func get(
        userFields: X.Joined<XContracts1.Bots.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Bots.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Bots.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetBotsResponse {
        try await self.contract.bots.get(XContracts1.Bots.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
    }

    public func create(handle: String, displayName: String? = nil, orgOnly: Bool? = nil, scopes: [String]? = nil) async throws(X.Failure) -> X.CreateBotResponse {
        try await self.contract.bots.create(XContracts1.Bots.Request.Create(handle: handle, displayName: displayName, orgOnly: orgOnly, scopes: scopes)).body
    }

    public func getReply(
        userFields: X.Joined<XContracts1.Bots.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts1.Bots.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts1.Bots.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.GetHeaders, X.GetBotsResponse> {
        try await self.contract.bots.get(XContracts1.Bots.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
    }

    public func createReply(
        handle: String,
        displayName: String? = nil,
        orgOnly: Bool? = nil,
        scopes: [String]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.CreateHeaders, X.CreateBotResponse> {
        try await self.contract.bots.create(XContracts1.Bots.Request.Create(handle: handle, displayName: displayName, orgOnly: orgOnly, scopes: scopes))
    }
}
