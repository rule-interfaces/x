public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateBlocksDataCashtags: Hashable, Sendable, JSON.Coded {
        public var fromIndex: Int64
        public var text: String
        public var toIndex: Int64

        public init(fromIndex: Int64, text: String, toIndex: Int64) {
            self.fromIndex = fromIndex
            self.text = text
            self.toIndex = toIndex
        }
    }
}
