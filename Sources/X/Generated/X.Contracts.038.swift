public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Calls: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var calls: X.Path.Calls { .init(contract: contract) }
}

extension X.Path.Calls {
    public func create(
        audioOnly: Bool? = nil,
        conversationId: String? = nil,
        joinPolicy: XContracts1.Calls.Request.Create.JoinPolicy? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.CreateCallResponse {
        try await self.contract.calls.create(XContracts1.Calls.Request.Create(audioOnly: audioOnly, conversationId: conversationId, joinPolicy: joinPolicy, title: title)).body
    }

    public func createReply(
        audioOnly: Bool? = nil,
        conversationId: String? = nil,
        joinPolicy: XContracts1.Calls.Request.Create.JoinPolicy? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Reply.CreateHeaders, X.CreateCallResponse> {
        try await self.contract.calls.create(XContracts1.Calls.Request.Create(audioOnly: audioOnly, conversationId: conversationId, joinPolicy: joinPolicy, title: title))
    }
}
