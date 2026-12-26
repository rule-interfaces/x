public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var source: X.User?
        public var target: X.User?

        public init(source: X.User? = nil, target: X.User? = nil) {
            self.source = source
            self.target = target
        }
    }
}
