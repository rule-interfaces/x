public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddListsMemberResponseData: Hashable, Sendable, JSON.Coded {
        public var isMember: Bool

        public init(isMember: Bool) {
            self.isMember = isMember
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveListsMemberByUserIdResponseData: Hashable, Sendable, JSON.Coded {
        public var isMember: Bool

        public init(isMember: Bool) {
            self.isMember = isMember
        }
    }
}
