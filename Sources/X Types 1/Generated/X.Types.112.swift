public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateListsResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteListsResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
