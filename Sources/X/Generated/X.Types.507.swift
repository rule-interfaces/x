public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaLibraryCategoriesResponseDataAdvertiserCategories: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64

        public init(description: String, id: Int64) {
            self.description = description
            self.id = id
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaLibraryCategoriesResponseDataVideoCategories: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64

        public init(description: String, id: Int64) {
            self.description = description
            self.id = id
        }
    }
}
