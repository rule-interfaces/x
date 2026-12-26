public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat {
    public struct Settings: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat {
    public var settings: X.Path.Chat.Settings { .init(contract: contract) }
}

extension X.Path.Chat.Settings {
    public func get(chatSettingsFields: X.Joined<XContracts1.Chat.Settings.Request.GetQuery.ChatSettingsFields>? = nil) async throws(X.Failure) -> X.GetChatSettingsResponse {
        try await self.contract.chat.settings.get(XContracts1.Chat.Settings.Request.GetQuery(chatSettingsFields: chatSettingsFields)).body
    }

    public func replace(
        allowDmsFrom: XContracts1.Chat.Settings.Request.Replace.AllowDmsFrom? = nil,
        alwaysAllowDmsFromSubscribers: Bool? = nil,
        avSettings: X.UpdateChatSettingsAvSettings? = nil,
        dmQualityFilter: XContracts1.Chat.Settings.Request.Replace.DmQualityFilter? = nil,
        dmReceiptSettings: XContracts1.Chat.Settings.Request.Replace.DmReceiptSettings? = nil
    ) async throws(X.Failure) -> X.UpdateChatSettingsResponse {
        try await self.contract.chat.settings.replace(
            XContracts1.Chat.Settings.Request.Replace(
                allowDmsFrom: allowDmsFrom,
                alwaysAllowDmsFromSubscribers: alwaysAllowDmsFromSubscribers,
                avSettings: avSettings,
                dmQualityFilter: dmQualityFilter,
                dmReceiptSettings: dmReceiptSettings
            )
        ).body
    }

    public func getReply(
        chatSettingsFields: X.Joined<XContracts1.Chat.Settings.Request.GetQuery.ChatSettingsFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Settings.Reply.GetHeaders, X.GetChatSettingsResponse> {
        try await self.contract.chat.settings.get(XContracts1.Chat.Settings.Request.GetQuery(chatSettingsFields: chatSettingsFields))
    }

    public func replaceReply(
        allowDmsFrom: XContracts1.Chat.Settings.Request.Replace.AllowDmsFrom? = nil,
        alwaysAllowDmsFromSubscribers: Bool? = nil,
        avSettings: X.UpdateChatSettingsAvSettings? = nil,
        dmQualityFilter: XContracts1.Chat.Settings.Request.Replace.DmQualityFilter? = nil,
        dmReceiptSettings: XContracts1.Chat.Settings.Request.Replace.DmReceiptSettings? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Settings.Reply.ReplaceHeaders, X.UpdateChatSettingsResponse> {
        try await self.contract.chat.settings.replace(
            XContracts1.Chat.Settings.Request.Replace(
                allowDmsFrom: allowDmsFrom,
                alwaysAllowDmsFromSubscribers: alwaysAllowDmsFromSubscribers,
                avSettings: avSettings,
                dmQualityFilter: dmQualityFilter,
                dmReceiptSettings: dmReceiptSettings
            )
        )
    }
}
