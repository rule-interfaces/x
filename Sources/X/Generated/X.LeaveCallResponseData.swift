public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveCallResponseData: Hashable, Sendable, JSON.Coded {
        public var left: Bool?

        public init(left: Bool? = nil) {
            self.left = left
        }
    }
}
