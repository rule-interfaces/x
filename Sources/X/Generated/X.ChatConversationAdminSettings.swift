public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatConversationAdminSettings: Hashable, Sendable, JSON.Coded {
        public var addMember: Bool?
        public var blockScreenCapture: Bool?
        public var editGroupInfo: Bool?
        public var editMessageTtl: Bool?
        public var sendMessage: Bool?
        public var startCall: Bool?

        public init(addMember: Bool? = nil, blockScreenCapture: Bool? = nil, editGroupInfo: Bool? = nil, editMessageTtl: Bool? = nil, sendMessage: Bool? = nil, startCall: Bool? = nil) {
            self.addMember = addMember
            self.blockScreenCapture = blockScreenCapture
            self.editGroupInfo = editGroupInfo
            self.editMessageTtl = editMessageTtl
            self.sendMessage = sendMessage
            self.startCall = startCall
        }
    }
}
