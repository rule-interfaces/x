public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaPublicMetrics: Hashable, Sendable, JSON.Coded {
        public var viewCount: Int64

        public init(viewCount: Int64) {
            self.viewCount = viewCount
        }
    }
}
