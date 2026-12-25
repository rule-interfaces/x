public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateBlocksEntityRanges: Hashable, Sendable, JSON.Coded {
        public var key: Int64
        public var length: Int64
        public var offset: Int64

        public init(key: Int64, length: Int64, offset: Int64) {
            self.key = key
            self.length = length
            self.offset = offset
        }
    }
}
