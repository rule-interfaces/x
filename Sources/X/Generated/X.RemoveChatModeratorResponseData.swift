public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatModeratorResponseData: Hashable, Sendable, JSON.Coded {
        public var moderatorUserIds: [String]

        public init(moderatorUserIds: [String]) {
            self.moderatorUserIds = moderatorUserIds
        }
    }
}
