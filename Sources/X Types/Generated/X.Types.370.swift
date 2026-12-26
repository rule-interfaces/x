public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.UpdateUserSourceResponseDataSource

        public init(source: X.UpdateUserSourceResponseDataSource) {
            self.source = source
        }
    }
}
