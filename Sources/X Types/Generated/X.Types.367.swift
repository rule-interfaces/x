public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserSourcesResponseData: Hashable, Sendable, JSON.Coded {
        public var sources: [X.ListUserSourcesResponseDataSources]

        public init(sources: [X.ListUserSourcesResponseDataSources]) {
            self.sources = sources
        }
    }
}
