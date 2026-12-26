public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct AdminSettings: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var adminSettings: X.Path.Chat.Conversations.Item.AdminSettings { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.AdminSettings {
    public func replace(
        actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]? = nil,
        addMember: Bool? = nil,
        blockScreenCapture: Bool? = nil,
        editGroupInfo: Bool? = nil,
        editMessageTtl: Bool? = nil,
        sendMessage: Bool? = nil,
        startCall: Bool? = nil
    ) async throws(X.Failure) -> X.UpdateChatGroupAdminSettingsResponse {
        try await self.contract.chat.conversations.adminSettings.replace(
            id: self.id,
            XContracts1.Chat.Conversations.AdminSettings.Request.Replace(
                actionSignatures: actionSignatures,
                addMember: addMember,
                blockScreenCapture: blockScreenCapture,
                editGroupInfo: editGroupInfo,
                editMessageTtl: editMessageTtl,
                sendMessage: sendMessage,
                startCall: startCall
            )
        ).body
    }

    public func replaceReply(
        actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]? = nil,
        addMember: Bool? = nil,
        blockScreenCapture: Bool? = nil,
        editGroupInfo: Bool? = nil,
        editMessageTtl: Bool? = nil,
        sendMessage: Bool? = nil,
        startCall: Bool? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders, X.UpdateChatGroupAdminSettingsResponse> {
        try await self.contract.chat.conversations.adminSettings.replace(
            id: self.id,
            XContracts1.Chat.Conversations.AdminSettings.Request.Replace(
                actionSignatures: actionSignatures,
                addMember: addMember,
                blockScreenCapture: blockScreenCapture,
                editGroupInfo: editGroupInfo,
                editMessageTtl: editMessageTtl,
                sendMessage: sendMessage,
                startCall: startCall
            )
        )
    }
}
