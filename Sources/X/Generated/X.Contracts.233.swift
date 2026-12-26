public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Broadcast {
    public struct State: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let broadcastId: String
    }
}

extension X.Path.Users.Item.Broadcast {
    public var state: X.Path.Users.Item.Broadcast.State { .init(contract: contract, id: id, broadcastId: broadcastId) }
}

extension X.Path.Users.Item.Broadcast.State {
    public func replace(
        state: String,
        chatOption: XContracts3.Users.Broadcasts.State.Request.Replace.ChatOption? = nil,
        locale: String? = nil,
        shouldNotTweet: XContracts3.Users.Broadcasts.State.Request.Replace.ShouldNotTweet? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.UpdateUserBroadcastStateResponse {
        try await self.contract.users.broadcasts.state.replace(
            id: self.id,
            broadcastId: self.broadcastId,
            XContracts3.Users.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
        ).body
    }

    public func replaceReply(
        state: String,
        chatOption: XContracts3.Users.Broadcasts.State.Request.Replace.ChatOption? = nil,
        locale: String? = nil,
        shouldNotTweet: XContracts3.Users.Broadcasts.State.Request.Replace.ShouldNotTweet? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.State.Reply.ReplaceHeaders, X.UpdateUserBroadcastStateResponse> {
        try await self.contract.users.broadcasts.state.replace(
            id: self.id,
            broadcastId: self.broadcastId,
            XContracts3.Users.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
        )
    }
}
