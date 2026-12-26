public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesConversationMessage: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesConversationMessageAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesConversationMessageAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}
