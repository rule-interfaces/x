public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserBroadcastsResponseDataNextToken: Hashable, Sendable, JSON.Coded {
        public var offset: String

        public init(offset: String) {
            self.offset = offset
        }
    }
}
