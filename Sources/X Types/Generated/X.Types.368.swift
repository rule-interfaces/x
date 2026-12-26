public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.CreateUserSourceResponseDataSource

        public init(source: X.CreateUserSourceResponseDataSource) {
            self.source = source
        }
    }
}
