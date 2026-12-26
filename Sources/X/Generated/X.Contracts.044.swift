public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Calls {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Calls {
    public func callAsFunction(_ id: String) -> X.Path.Calls.Item { .init(contract: contract, id: id) }
}

extension X.Path.Calls.Item {
    public func get(
        callFields: X.Joined<XContracts1.Calls.Request.GetQuery.CallFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Calls.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetCallResponse {
        try await self.contract.calls.get(id: self.id, XContracts1.Calls.Request.GetQuery(callFields: callFields, expansions: expansions, userFields: userFields)).body
    }

    public func join(guest: X.JoinCallGuest? = nil, media: X.JoinCallMedia? = nil) async throws(X.Failure) -> X.JoinCallResponse {
        try await self.contract.calls.join(id: self.id, XContracts1.Calls.Request.Join(guest: guest, media: media)).body
    }

    public func leave(sessionId: String? = nil) async throws(X.Failure) -> X.LeaveCallResponse {
        try await self.contract.calls.leave(id: self.id, XContracts1.Calls.Request.Leave(sessionId: sessionId)).body
    }

    public func getReply(
        callFields: X.Joined<XContracts1.Calls.Request.GetQuery.CallFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Calls.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Reply.GetHeaders, X.GetCallResponse> {
        try await self.contract.calls.get(id: self.id, XContracts1.Calls.Request.GetQuery(callFields: callFields, expansions: expansions, userFields: userFields))
    }

    public func joinReply(guest: X.JoinCallGuest? = nil, media: X.JoinCallMedia? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Reply.JoinHeaders, X.JoinCallResponse> {
        try await self.contract.calls.join(id: self.id, XContracts1.Calls.Request.Join(guest: guest, media: media))
    }

    public func leaveReply(sessionId: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Reply.LeaveHeaders, X.LeaveCallResponse> {
        try await self.contract.calls.leave(id: self.id, XContracts1.Calls.Request.Leave(sessionId: sessionId))
    }
}
