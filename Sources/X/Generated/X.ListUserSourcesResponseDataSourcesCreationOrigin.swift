public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserSourcesResponseDataSourcesCreationOrigin: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var originalName: String?
        public var value: Int64?

        public init(name: String? = nil, originalName: String? = nil, value: Int64? = nil) {
            self.name = name
            self.originalName = originalName
            self.value = value
        }
    }
}
