public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.GetUserSourceResponseDataSource

        public init(source: X.GetUserSourceResponseDataSource) {
            self.source = source
        }
    }
}
