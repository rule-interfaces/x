public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChatGroupMembersResponseData: Hashable, Sendable, JSON.Coded {
        public var currentMemberIds: [String]
        public var conversationKeyChangeSequenceId: String?

        public init(currentMemberIds: [String], conversationKeyChangeSequenceId: String? = nil) {
            self.currentMemberIds = currentMemberIds
            self.conversationKeyChangeSequenceId = conversationKeyChangeSequenceId
        }
    }
}
