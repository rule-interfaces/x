public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item {
    public struct State: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts.Item {
    public var state: X.Path.Broadcasts.Item.State { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Item.State {
    public func replace(state: String, chatOption: Int64? = nil, locale: String? = nil, shouldNotTweet: Bool? = nil, title: String? = nil) async throws(X.Failure) -> X.UpdateBroadcastStateResponse {
        try await self.contract.broadcasts.state.replace(
            id: self.id,
            XContracts1.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
        ).body
    }

    public func replaceReply(
        state: String,
        chatOption: Int64? = nil,
        locale: String? = nil,
        shouldNotTweet: Bool? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.State.Reply.ReplaceHeaders, X.UpdateBroadcastStateResponse> {
        try await self.contract.broadcasts.state.replace(
            id: self.id,
            XContracts1.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
        )
    }
}
